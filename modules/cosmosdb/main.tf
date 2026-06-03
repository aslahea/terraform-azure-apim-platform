# 1. CosmosDB Account
resource "azurerm_cosmosdb_account" "db_account" {
  name                = var.cosmos_account_name
  resource_group_name = var.resource_group_name
  location            = var.location
  offer_type          = "Standard"
  kind                = "GlobalDocumentDB" # SQL API

  # Enterprise Security: Disable all public access, forcing traffic over the Private Endpoint
  public_network_access_enabled = false

  consistency_policy {
    consistency_level       = "Session" # Gold standard for balancing latency and read consistency
    max_interval_in_seconds = 5
    max_staleness_prefix    = 100
  }

  geo_location {
    location          = var.location
    failover_priority = 0
  }

  tags = var.tags
}

# 2. CosmosDB SQL Database
resource "azurerm_cosmosdb_sql_database" "db" {
  name                = var.database_name
  resource_group_name = var.resource_group_name
  account_name        = azurerm_cosmosdb_account.db_account.name
}

# 3. CosmosDB SQL Container
resource "azurerm_cosmosdb_sql_container" "container" {
  name                = var.container_name
  resource_group_name = var.resource_group_name
  account_name        = azurerm_cosmosdb_account.db_account.name
  database_name       = azurerm_cosmosdb_sql_database.db.name
  partition_key_paths = [var.partition_key_path]
  throughput          = 400 # Lowest manual throughput to minimize cost in dev
}

# ==========================================
# Private Link Infrastructure
# ==========================================

# 4. Private DNS Zone for CosmosDB SQL API
resource "azurerm_private_dns_zone" "dns" {
  name                = "privatelink.documents.azure.com"
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

# 5. Link the Private DNS Zone to the Spoke VNet
resource "azurerm_private_dns_zone_virtual_network_link" "link" {
  name                  = "link-cosmos-vnet"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.dns.name
  virtual_network_id    = var.vnet_id
  registration_enabled  = false
}

# 6. CosmosDB Private Endpoint
resource "azurerm_private_endpoint" "pe" {
  name                = "pe-cosmos"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.subnet_id
  tags                = var.tags

  private_service_connection {
    name                           = "psc-cosmos"
    private_connection_resource_id = azurerm_cosmosdb_account.db_account.id
    subresource_names              = ["Sql"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "dns-group-cosmos"
    private_dns_zone_ids = [azurerm_private_dns_zone.dns.id]
  }

  # Ensure DNS registration is complete before creating the endpoint link to avoid race conditions
  depends_on = [
    azurerm_private_dns_zone_virtual_network_link.link
  ]
}

# ==========================================
# Variables
# ==========================================
variable "cosmos_account_name" {
  description = "The name of the CosmosDB Account. Must be globally unique, 3-44 characters, numbers and lowercase letters only."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group."
  type        = string
}

variable "location" {
  description = "The Azure region where CosmosDB will be created."
  type        = string
}

variable "vnet_id" {
  description = "The ID of the Virtual Network to link the Private DNS Zone."
  type        = string
}

variable "subnet_id" {
  description = "The ID of the Subnet where the Private Endpoint will be created."
  type        = string
}

variable "database_name" {
  description = "The name of the SQL Database."
  type        = string
  default     = "platform-db"
}

variable "container_name" {
  description = "The name of the SQL Container."
  type        = string
  default     = "items"
}

variable "partition_key_path" {
  description = "The partition key path for the container."
  type        = string
  default     = "/id"
}

variable "tags" {
  description = "A mapping of tags to assign to the CosmosDB resources."
  type        = map(string)
  default     = {}
}

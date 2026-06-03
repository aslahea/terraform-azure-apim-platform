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
  partition_key_path  = var.partition_key_path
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

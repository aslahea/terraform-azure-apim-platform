locals {
  common_tags = {
    environment = var.environment
    project     = var.project_name
    managed_by  = "terraform"
  }
}

# ==============================================================================
# 1. Resource Group
# ==============================================================================
module "resource_group" {
  source = "../../modules/resource-group"

  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags
}

# ==============================================================================
# 2. Virtual Network
# ==============================================================================
module "virtual_network" {
  source = "../../modules/virtual-network"

  vnet_name           = var.vnet_name
  resource_group_name = module.resource_group.resource_group_name
  location            = module.resource_group.location
  address_space       = var.vnet_address_space
  tags                = var.tags
}

# ==============================================================================
# 3. Subnets
# ==============================================================================

# APIM Subnet
module "apim_subnet" {
  source = "../../modules/subnet"

  subnet_name         = var.apim_subnet_name
  resource_group_name = module.resource_group.resource_group_name
  vnet_name           = module.virtual_network.vnet_name
  address_prefixes    = var.apim_subnet_prefix
}

# Backend Subnet (Delegated to Server Farms for Function App Integration)
module "backend_subnet" {
  source = "../../modules/subnet"

  subnet_name         = var.backend_subnet_name
  resource_group_name = module.resource_group.resource_group_name
  vnet_name           = module.virtual_network.vnet_name
  address_prefixes    = var.backend_subnet_prefix

  delegation = {
    name = "function-app-delegation"
    service_delegation = {
      name    = "Microsoft.Web/serverFarms"
      actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
    }
  }
}

# Database / Private Endpoint Subnet
module "database_subnet" {
  source = "../../modules/subnet"

  subnet_name                               = var.database_subnet_name
  resource_group_name                       = module.resource_group.resource_group_name
  vnet_name                                 = module.virtual_network.vnet_name
  address_prefixes                          = var.database_subnet_prefix
  private_endpoint_network_policies_enabled = true
}

# ==============================================================================
# 4. Network Security Groups (NSGs)
# ==============================================================================

# APIM Subnet NSG
module "nsg_apim" {
  source = "../../modules/network-security-group"

  nsg_name            = "nsg-apim"
  resource_group_name = module.resource_group.resource_group_name
  location            = module.resource_group.location
  tags                = var.tags

  rules = [
    {
      name                       = "Allow-HTTPS-Inbound"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_ranges    = ["80", "443"]
      source_address_prefix      = "Internet"
      destination_address_prefix = "*"
    },
    {
      name                       = "Allow-APIM-Management-Inbound"
      priority                   = 110
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "3443"
      source_address_prefix      = "ApiManagement"
      destination_address_prefix = "*"
    },
    {
      name                       = "Allow-AzureLoadBalancer-Inbound"
      priority                   = 120
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "6390"
      source_address_prefix      = "AzureLoadBalancer"
      destination_address_prefix = "*"
    }
  ]
}

# Backend Subnet NSG
module "backend_nsg" {
  source = "../../modules/network-security-group"

  nsg_name             = var.backend_nsg_name
  resource_group_name  = module.resource_group.resource_group_name
  location             = var.location
  enable_backend_rules = true
  tags                 = local.common_tags

  rules = [
    {
      name                       = "Allow-APIM-Subnet-Inbound"
      priority                   = 120
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_ranges    = ["80", "443"]
      source_address_prefix      = var.apim_subnet_prefix[0]
      destination_address_prefix = "*"
    },
    {
      name                       = "Deny-All-Other-Inbound"
      priority                   = 1000
      direction                  = "Inbound"
      access                     = "Deny"
      protocol                   = "*"
      source_port_range          = "*"
      destination_port_range     = "*"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  ]
}

# Database Subnet NSG
module "nsg_pe" {
  source = "../../modules/network-security-group"

  nsg_name            = "nsg-pe"
  resource_group_name = module.resource_group.resource_group_name
  location            = module.resource_group.location
  tags                = var.tags

  rules = [
    {
      name                       = "Allow-Backend-Subnet-Inbound"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_ranges    = ["443", "10250", "10251", "10252", "10253", "10254", "10255"]
      source_address_prefix      = var.backend_subnet_prefix[0]
      destination_address_prefix = "*"
    },
    {
      name                       = "Deny-All-Inbound"
      priority                   = 1000
      direction                  = "Inbound"
      access                     = "Deny"
      protocol                   = "*"
      source_port_range          = "*"
      destination_port_range     = "*"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    },
    {
      name                       = "Deny-Outbound-Internet"
      priority                   = 110
      direction                  = "Outbound"
      access                     = "Deny"
      protocol                   = "*"
      source_port_range          = "*"
      destination_port_range     = "*"
      source_address_prefix      = "*"
      destination_address_prefix = "Internet"
    }
  ]
}

# ==============================================================================
# 5. Subnet-NSG Associations
# ==============================================================================

resource "azurerm_subnet_network_security_group_association" "apim" {
  subnet_id                 = module.apim_subnet.subnet_id
  network_security_group_id = module.nsg_apim.nsg_id
}

resource "azurerm_subnet_network_security_group_association" "backend" {
  subnet_id                 = module.backend_subnet.subnet_id
  network_security_group_id = module.backend_nsg.nsg_id
}

resource "azurerm_subnet_network_security_group_association" "pe" {
  subnet_id                 = module.database_subnet.subnet_id
  network_security_group_id = module.nsg_pe.nsg_id
}

# ==============================================================================
# 6. Centralized Monitoring (Log Analytics & Application Insights)
# ==============================================================================
module "monitoring" {
  source = "../../modules/monitoring"

  workspace_name      = var.workspace_name
  insights_name       = var.insights_name
  resource_group_name = module.resource_group.resource_group_name
  location            = module.resource_group.location
  tags                = var.tags
}

# ==============================================================================
# 7. Storage Account (Function Backend)
# ==============================================================================
module "storage_account" {
  source = "../../modules/storage-account"

  storage_account_name = var.storage_account_name
  resource_group_name  = module.resource_group.resource_group_name
  location             = module.resource_group.location
  tags                 = var.tags
}

# ==============================================================================
# 8. App Service Plan
# ==============================================================================
module "app_service_plan" {
  source = "../../modules/app-service-plan"

  plan_name           = var.plan_name
  resource_group_name = module.resource_group.resource_group_name
  location            = module.resource_group.location
  tags                = var.tags
}

# ==============================================================================
# 9. CosmosDB Database & Private Endpoint
# ==============================================================================
module "cosmosdb" {
  source = "../../modules/cosmosdb"

  cosmos_account_name = var.cosmos_account_name
  resource_group_name = module.resource_group.resource_group_name
  location            = module.resource_group.location
  vnet_id             = module.virtual_network.vnet_id
  subnet_id           = module.database_subnet.subnet_id
  tags                = var.tags
}

# ==============================================================================
# 10. Function App
# ==============================================================================
module "function_app" {
  source = "../../modules/function-app"

  function_app_name          = var.function_app_name
  resource_group_name        = module.resource_group.resource_group_name
  location                   = module.resource_group.location
  storage_account_name       = module.storage_account.name
  storage_account_access_key = module.storage_account.primary_access_key
  service_plan_id            = module.app_service_plan.id
  subnet_id                  = module.backend_subnet.subnet_id # Outbound VNet integration

  app_settings = {
    "COSMOS_DB_ENDPOINT"                    = module.cosmosdb.endpoint
    "COSMOS_DB_KEY"                         = module.cosmosdb.primary_key
    "COSMOS_DB_DATABASE"                    = module.cosmosdb.database_name
    "COSMOS_DB_CONTAINER"                   = module.cosmosdb.container_name
    "APPLICATIONINSIGHTS_CONNECTION_STRING" = module.monitoring.connection_string
  }

  tags = var.tags
}

# ==============================================================================
# 11. API Management Service (Gateway)
# ==============================================================================
module "apim" {
  source = "../../modules/apim"

  apim_name           = var.apim_name
  resource_group_name = module.resource_group.resource_group_name
  location            = module.resource_group.location
  subnet_id           = module.apim_subnet.subnet_id                      # APIM VNet integration subnet
  backend_api_url     = "https://${module.function_app.default_hostname}" # Route to Function App
  tags                = var.tags
}
variable "resource_group_name" {
  description = "The name of the Resource Group to create."
  type        = string
  default     = "rg-apim-platform-dev-eastus"
}

variable "location" {
  description = "The Azure region to deploy all resources."
  type        = string
  default     = "eastus"
}

variable "vnet_name" {
  description = "The name of the Virtual Network."
  type        = string
  default     = "vnet-apim-platform-dev-eastus"
}

variable "vnet_address_space" {
  description = "The Address Space for the Virtual Network."
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "apim_subnet_name" {
  type = string
}

variable "backend_subnet_name" {
  type = string
}

variable "database_subnet_name" {
  type = string
}

variable "apim_subnet_prefix" {
  type = list(string)
}

variable "backend_subnet_prefix" {
  type = list(string)
}

variable "database_subnet_prefix" {
  type = list(string)
}

variable "backend_nsg_name" {
  type = string
}

variable "storage_account_name" {
  description = "The name of the Storage Account for the Function App. Must be globally unique, 3-24 characters."
  type        = string
  default     = "saapimplatformdeveus"
}

variable "plan_name" {
  description = "The name of the App Service Plan."
  type        = string
  default     = "asp-apim-platform-dev-eastus"
}

variable "function_app_name" {
  description = "The name of the Function App."
  type        = string
  default     = "func-apim-platform-dev-eastus"
}

variable "cosmos_account_name" {
  description = "The name of the CosmosDB Account. Must be globally unique, 3-44 characters, numbers and lowercase letters only."
  type        = string
  default     = "cosmos-apim-platform-dev-eus"
}

variable "apim_name" {
  description = "The name of the API Management Service. Must be globally unique, lowercase, alphanumeric, 3-50 characters."
  type        = string
  default     = "apim-apim-platform-dev-eus"
}

variable "workspace_name" {
  description = "The name of the Log Analytics Workspace."
  type        = string
  default     = "law-apim-platform-dev-eastus"
}

variable "insights_name" {
  description = "The name of the Application Insights instance."
  type        = string
  default     = "appi-apim-platform-dev-eastus"
}

variable "tags" {
  description = "A map of common tags to apply to all resources."
  type        = map(string)
  default = {
    Environment = "Development"
    Project     = "APIM Platform"
    ManagedBy   = "Terraform"
  }
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "project_name" {
  description = "Project name"
  type        = string
}

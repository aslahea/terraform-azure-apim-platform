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
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  address_space       = var.vnet_address_space
  tags                = var.tags
}

# ==============================================================================
# 3. Subnets
# ==============================================================================

# APIM Subnet
module "subnet_apim" {
  source = "../../modules/subnet"

  subnet_name         = "snet-apim"
  resource_group_name = module.resource_group.name
  vnet_name           = module.virtual_network.name
  address_prefixes     = [var.apim_subnet_cidr]
}

# Backend Subnet (Delegated to Server Farms for Function App Integration)
module "subnet_backend" {
  source = "../../modules/subnet"

  subnet_name         = "snet-backend"
  resource_group_name = module.resource_group.name
  vnet_name           = module.virtual_network.name
  address_prefixes     = [var.backend_subnet_cidr]

  delegation = {
    name = "function-app-delegation"
    service_delegation = {
      name    = "Microsoft.Web/serverFarms"
      actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
    }
  }
}

# Database / Private Endpoint Subnet
module "subnet_pe" {
  source = "../../modules/subnet"

  subnet_name                               = "snet-pe"
  resource_group_name                       = module.resource_group.name
  vnet_name                                 = module.virtual_network.name
  address_prefixes                          = [var.pe_subnet_cidr]
  private_endpoint_network_policies_enabled = true
}

# ==============================================================================
# 4. Network Security Groups (NSGs)
# ==============================================================================

# APIM Subnet NSG
module "nsg_apim" {
  source = "../../modules/network-security-group"

  nsg_name            = "nsg-apim"
  resource_group_name = module.resource_group.name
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
module "nsg_backend" {
  source = "../../modules/network-security-group"

  nsg_name            = "nsg-backend"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  tags                = var.tags

  rules = [
    {
      name                       = "Allow-APIM-Subnet-Inbound"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_ranges    = ["80", "443"]
      source_address_prefix      = var.apim_subnet_cidr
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
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  tags                = var.tags

  rules = [
    {
      name                         = "Allow-Backend-Subnet-Inbound"
      priority                     = 100
      direction                    = "Inbound"
      access                       = "Allow"
      protocol                     = "Tcp"
      source_port_range            = "*"
      destination_port_ranges      = ["443", "10250", "10251", "10252", "10253", "10254", "10255"]
      source_address_prefix        = var.backend_subnet_cidr
      destination_address_prefix   = "*"
    },
    {
      name                         = "Deny-All-Inbound"
      priority                     = 1000
      direction                    = "Inbound"
      access                       = "Deny"
      protocol                     = "*"
      source_port_range            = "*"
      destination_port_range       = "*"
      source_address_prefix        = "*"
      destination_address_prefix   = "*"
    },
    {
      name                         = "Deny-Outbound-Internet"
      priority                     = 110
      direction                    = "Outbound"
      access                       = "Deny"
      protocol                     = "*"
      source_port_range            = "*"
      destination_port_range       = "*"
      source_address_prefix        = "*"
      destination_address_prefix   = "Internet"
    }
  ]
}

# ==============================================================================
# 5. Subnet-NSG Associations
# ==============================================================================

resource "azurerm_subnet_network_security_group_association" "apim" {
  subnet_id                 = module.subnet_apim.id
  network_security_group_id = module.nsg_apim.id
}

resource "azurerm_subnet_network_security_group_association" "backend" {
  subnet_id                 = module.subnet_backend.id
  network_security_group_id = module.nsg_backend.id
}

resource "azurerm_subnet_network_security_group_association" "pe" {
  subnet_id                 = module.subnet_pe.id
  network_security_group_id = module.nsg_pe.id
}

# ==============================================================================
# 6. Centralized Monitoring (Log Analytics & Application Insights)
# ==============================================================================
module "monitoring" {
  source = "../../modules/monitoring"

  workspace_name      = var.workspace_name
  insights_name       = var.insights_name
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  tags                = var.tags
}

# ==============================================================================
# 7. Storage Account (Function Backend)
# ==============================================================================
module "storage_account" {
  source = "../../modules/storage-account"

  storage_account_name = var.storage_account_name
  resource_group_name  = module.resource_group.name
  location             = module.resource_group.location
  tags                 = var.tags
}

# ==============================================================================
# 8. App Service Plan
# ==============================================================================
module "app_service_plan" {
  source = "../../modules/app-service-plan"

  plan_name           = var.plan_name
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  tags                = var.tags
}

# ==============================================================================
# 9. CosmosDB Database & Private Endpoint
# ==============================================================================
module "cosmosdb" {
  source = "../../modules/cosmosdb"

  cosmos_account_name = var.cosmos_account_name
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  vnet_id             = module.virtual_network.id
  subnet_id           = module.subnet_pe.id
  tags                = var.tags
}

# ==============================================================================
# 10. Function App
# ==============================================================================
module "function_app" {
  source = "../../modules/function-app"

  function_app_name          = var.function_app_name
  resource_group_name        = module.resource_group.name
  location                   = module.resource_group.location
  storage_account_name       = module.storage_account.name
  storage_account_access_key = module.storage_account.primary_access_key
  service_plan_id            = module.app_service_plan.id
  subnet_id                  = module.subnet_backend.id # Outbound VNet integration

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
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  subnet_id           = module.subnet_apim.id # APIM VNet integration subnet
  backend_api_url     = "https://${module.function_app.default_hostname}" # Route to Function App
  tags                = var.tags
}

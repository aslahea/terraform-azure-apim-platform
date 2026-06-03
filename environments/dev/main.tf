# ==============================================================================
# Resource Group Creation
# ==============================================================================
# Creating the Resource Group at the environment level decouples resource lifecycle 
# management from the child modules, allowing modules to be reused inside existing 
# enterprise Resource Groups.
resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

# ==============================================================================
# Networking Module
# ==============================================================================
module "networking" {
  source = "../../modules/networking"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  vnet_name           = var.vnet_name
  vnet_address_space  = var.vnet_address_space
  apim_subnet_cidr    = var.apim_subnet_cidr
  backend_subnet_cidr = var.backend_subnet_cidr
  pe_subnet_cidr      = var.pe_subnet_cidr
  tags                = var.tags
}

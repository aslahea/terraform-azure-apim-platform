resource "azurerm_subnet" "subnet" {
  name                                      = var.subnet_name
  resource_group_name                       = var.resource_group_name
  virtual_network_name                      = var.vnet_name
  address_prefixes                          = var.address_prefixes
  private_endpoint_network_policies_enabled = var.private_endpoint_network_policies_enabled

  dynamic "delegation" {
    for_each = var.delegation != null ? [var.delegation] : []
    content {
      name = delegation.value.name
      service_delegation {
        name    = delegation.value.service_delegation.name
        actions = delegation.value.service_delegation.actions
      }
    }
  }
}

# ==========================================
# Variables
# ==========================================
variable "subnet_name" {
  description = "The name of the Subnet."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group in which to create the Subnet."
  type        = string
}

variable "vnet_name" {
  description = "The name of the Virtual Network."
  type        = string
}

variable "address_prefixes" {
  description = "The address prefixes for the Subnet."
  type        = list(string)
}

variable "private_endpoint_network_policies_enabled" {
  description = "Enable or disable network policies for private endpoints on the Subnet."
  type        = bool
  default     = true
}

variable "delegation" {
  description = "Optional configuration block for subnet delegation (e.g. for App Service VNet integration)."
  type = object({
    name = string
    service_delegation = object({
      name    = string
      actions = list(string)
    })
  })
  default = null
}

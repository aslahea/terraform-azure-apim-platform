resource "azurerm_virtual_network" "this" {
  name                = var.vnet_name
  address_space       = var.address_space
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

# ==========================================
# Variables
# ==========================================
variable "vnet_name" {
  description = "The name of the Virtual Network."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group in which to create the Virtual Network."
  type        = string
}

variable "location" {
  description = "The Azure region where the Virtual Network will be created."
  type        = string
}

variable "address_space" {
  description = "The address space (CIDR blocks) of the Virtual Network."
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "tags" {
  description = "A mapping of tags to assign to the Virtual Network."
  type        = map(string)
  default     = {}
}

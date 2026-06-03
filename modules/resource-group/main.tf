resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

# ==========================================
# Variables
# ==========================================
variable "resource_group_name" {
  description = "The name of the Resource Group."
  type        = string
}

variable "location" {
  description = "The Azure region where the Resource Group will be created."
  type        = string
}

variable "tags" {
  description = "A mapping of tags to assign to the Resource Group."
  type        = map(string)
  default     = {}
}

# Using the modern azurerm_service_plan resource which replaces the deprecated 
# azurerm_app_service_plan. This aligns with latest terraform-azurerm provider patterns.
resource "azurerm_service_plan" "asp" {
  name                = var.plan_name
  resource_group_name = var.resource_group_name
  location            = var.location
  os_type             = var.os_type
  sku_name            = var.sku_name
  tags                = var.tags
}

# ==========================================
# Variables
# ==========================================
variable "plan_name" {
  description = "The name of the App Service Plan."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group."
  type        = string
}

variable "location" {
  description = "The Azure region where the App Service Plan will be created."
  type        = string
}

variable "os_type" {
  description = "The O/S type for the App Service Plan (Windows, Linux, or WindowsContainer)."
  type        = string
  default     = "Linux"
}

variable "sku_name" {
  description = "The SKU for the App Service Plan (e.g. B1, S1, EP1)."
  type        = string
  default     = "B1" # Default to B1 to support VNet integration cheaply in dev.
}

variable "tags" {
  description = "A mapping of tags to assign to the App Service Plan."
  type        = map(string)
  default     = {}
}

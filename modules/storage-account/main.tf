resource "azurerm_storage_account" "sa" {
  name                     = var.storage_account_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type

  # Enterprise Security Settings
  enable_https_traffic_only = true
  min_tls_version           = "TLS1_2"

  tags = var.tags
}

# ==========================================
# Variables
# ==========================================
variable "storage_account_name" {
  description = "The name of the Storage Account. Must be globally unique, 3-24 characters, numbers and lowercase letters only."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group."
  type        = string
}

variable "location" {
  description = "The Azure region where the Storage Account will be created."
  type        = string
}

variable "account_tier" {
  description = "Defines the Tier to use for this storage account (Standard or Premium)."
  type        = string
  default     = "Standard"
}

variable "account_replication_type" {
  description = "Defines the type of replication to use for this storage account (e.g. LRS, GRS)."
  type        = string
  default     = "LRS"
}

variable "tags" {
  description = "A mapping of tags to assign to the Storage Account."
  type        = map(string)
  default     = {}
}

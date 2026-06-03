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

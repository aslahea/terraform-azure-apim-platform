variable "cosmos_account_name" {
  description = "The name of the CosmosDB Account. Must be globally unique, 3-44 characters, numbers and lowercase letters only."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group."
  type        = string
}

variable "location" {
  description = "The Azure region where CosmosDB will be created."
  type        = string
}

variable "vnet_id" {
  description = "The ID of the Virtual Network to link the Private DNS Zone."
  type        = string
}

variable "subnet_id" {
  description = "The ID of the Subnet where the Private Endpoint will be created."
  type        = string
}

variable "database_name" {
  description = "The name of the SQL Database."
  type        = string
  default     = "platform-db"
}

variable "container_name" {
  description = "The name of the SQL Container."
  type        = string
  default     = "items"
}

variable "partition_key_path" {
  description = "The partition key path for the container."
  type        = string
  default     = "/id"
}

variable "tags" {
  description = "A mapping of tags to assign to the CosmosDB resources."
  type        = map(string)
  default     = {}
}

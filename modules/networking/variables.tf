variable "resource_group_name" {
  description = "The name of the resource group in which to create the networking resources."
  type        = string
}

variable "location" {
  description = "The Azure region where resources will be provisioned."
  type        = string
}

variable "vnet_name" {
  description = "The name of the Virtual Network."
  type        = string
}

variable "vnet_address_space" {
  description = "The address space (CIDR block) of the Virtual Network."
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "apim_subnet_cidr" {
  description = "The subnet CIDR block for Azure API Management."
  type        = string
  default     = "10.0.1.0/24"
}

variable "backend_subnet_cidr" {
  description = "The subnet CIDR block for the Backend Function App."
  type        = string
  default     = "10.0.2.0/24"
}

variable "pe_subnet_cidr" {
  description = "The subnet CIDR block for Private Endpoints (CosmosDB, Key Vault, etc.)."
  type        = string
  default     = "10.0.3.0/24"
}

variable "tags" {
  description = "A mapping of tags to assign to the resources."
  type        = map(string)
  default     = {}
}

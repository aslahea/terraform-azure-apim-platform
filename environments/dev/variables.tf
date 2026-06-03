variable "resource_group_name" {
  description = "The name of the Resource Group to create."
  type        = string
  default     = "rg-apim-platform-dev-eastus"
}

variable "location" {
  description = "The Azure region to deploy all resources."
  type        = string
  default     = "eastus"
}

variable "vnet_name" {
  description = "The name of the Virtual Network."
  type        = string
  default     = "vnet-apim-platform-dev-eastus"
}

variable "vnet_address_space" {
  description = "The Address Space for the Virtual Network."
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "apim_subnet_cidr" {
  description = "Subnet CIDR for API Management."
  type        = string
  default     = "10.0.1.0/24"
}

variable "backend_subnet_cidr" {
  description = "Subnet CIDR for Backend Application integration."
  type        = string
  default     = "10.0.2.0/24"
}

variable "pe_subnet_cidr" {
  description = "Subnet CIDR for Private Endpoints."
  type        = string
  default     = "10.0.3.0/24"
}

variable "storage_account_name" {
  description = "The name of the Storage Account for the Function App. Must be globally unique, 3-24 characters."
  type        = string
  default     = "saapimplatformdeveus"
}

variable "plan_name" {
  description = "The name of the App Service Plan."
  type        = string
  default     = "asp-apim-platform-dev-eastus"
}

variable "function_app_name" {
  description = "The name of the Function App."
  type        = string
  default     = "func-apim-platform-dev-eastus"
}

variable "cosmos_account_name" {
  description = "The name of the CosmosDB Account. Must be globally unique, 3-44 characters, numbers and lowercase letters only."
  type        = string
  default     = "cosmos-apim-platform-dev-eus"
}

variable "apim_name" {
  description = "The name of the API Management Service. Must be globally unique, lowercase, alphanumeric, 3-50 characters."
  type        = string
  default     = "apim-apim-platform-dev-eus"
}

variable "workspace_name" {
  description = "The name of the Log Analytics Workspace."
  type        = string
  default     = "law-apim-platform-dev-eastus"
}

variable "insights_name" {
  description = "The name of the Application Insights instance."
  type        = string
  default     = "appi-apim-platform-dev-eastus"
}

variable "tags" {
  description = "A map of common tags to apply to all resources."
  type        = map(string)
  default = {
    Environment = "Development"
    Project     = "APIM Platform"
    ManagedBy   = "Terraform"
  }
}

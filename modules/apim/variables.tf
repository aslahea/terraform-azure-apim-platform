variable "apim_name" {
  description = "The name of the API Management Service. Must be globally unique, lowercase, alphanumeric, 3-50 characters."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group."
  type        = string
}

variable "location" {
  description = "The Azure region where API Management will be created."
  type        = string
}

variable "publisher_name" {
  description = "The publisher name for API Management alerts and emails."
  type        = string
  default     = "Enterprise Platform Team"
}

variable "publisher_email" {
  description = "The publisher contact email."
  type        = string
  default     = "admin@enterprise.com"
}

variable "sku_name" {
  description = "The SKU pricing tier for API Management (e.g. Developer_1, Premium_1)."
  type        = string
  default     = "Developer_1" # Developer SKU is cost-effective and supports VNet integration.
}

variable "subnet_id" {
  description = "The ID of the dedicated Subnet where API Management will be deployed."
  type        = string
  default     = null
}

variable "backend_api_url" {
  description = "The URL of the backend API (e.g. Function App URL) that APIM will proxy to."
  type        = string
}

variable "tags" {
  description = "A mapping of tags to assign to the API Management resources."
  type        = map(string)
  default     = {}
}

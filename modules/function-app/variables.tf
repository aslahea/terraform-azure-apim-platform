variable "function_app_name" {
  description = "The name of the Function App."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group."
  type        = string
}

variable "location" {
  description = "The Azure region where the Function App will be created."
  type        = string
}

variable "storage_account_name" {
  description = "The name of the backend Storage Account."
  type        = string
}

variable "storage_account_access_key" {
  description = "The access key for the backend Storage Account."
  type        = string
  sensitive   = true
}

variable "service_plan_id" {
  description = "The ID of the App Service Plan hosting the Function App."
  type        = string
}

variable "subnet_id" {
  description = "The ID of the delegated Subnet for regional outbound VNet integration."
  type        = string
  default     = null
}

variable "node_version" {
  description = "The version of Node.js to run (e.g. 18, 20). If null, python_version must be set."
  type        = string
  default     = "18"
}

variable "python_version" {
  description = "The version of Python to run (e.g. 3.10). If null, node_version must be set."
  type        = string
  default     = null
}

variable "app_settings" {
  description = "A mapping of application settings to inject into the Function App."
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "A mapping of tags to assign to the Function App."
  type        = map(string)
  default     = {}
}

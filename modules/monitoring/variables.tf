variable "workspace_name" {
  description = "The name of the Log Analytics Workspace."
  type        = string
}

variable "insights_name" {
  description = "The name of the Application Insights instance."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group."
  type        = string
}

variable "location" {
  description = "The Azure region where monitoring resources will be created."
  type        = string
}

variable "retention_in_days" {
  description = "The data retention period in days for Log Analytics (30-730)."
  type        = number
  default     = 30
}

variable "tags" {
  description = "A mapping of tags to assign to the monitoring resources."
  type        = map(string)
  default     = {}
}

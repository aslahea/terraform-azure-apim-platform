# 1. Log Analytics Workspace
resource "azurerm_log_analytics_workspace" "law" {
  name                = var.workspace_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018" # Default standard SKU
  retention_in_days   = var.retention_in_days
  tags                = var.tags
}

# 2. Application Insights (Workspace-based)
# Modern Azure pattern: Classic App Insights is deprecated. All new App Insights instances 
# must be backed by a Log Analytics Workspace to unify queries and resource cost management.
resource "azurerm_application_insights" "insights" {
  name                = var.insights_name
  location            = var.location
  resource_group_name = var.resource_group_name
  workspace_id        = azurerm_log_analytics_workspace.law.id
  application_type    = "web"
  tags                = var.tags
}

# ==========================================
# Variables
# ==========================================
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

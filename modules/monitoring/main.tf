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

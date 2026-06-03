output "workspace_id" {
  description = "The ID of the Log Analytics Workspace."
  value       = azurerm_log_analytics_workspace.law.id
}

output "workspace_name" {
  description = "The name of the Log Analytics Workspace."
  value       = azurerm_log_analytics_workspace.law.name
}

output "instrumentation_key" {
  description = "The Instrumentation Key for Application Insights."
  value       = azurerm_application_insights.insights.instrumentation_key
  sensitive   = true
}

output "connection_string" {
  description = "The Connection String for Application Insights."
  value       = azurerm_application_insights.insights.connection_string
  sensitive   = true
}

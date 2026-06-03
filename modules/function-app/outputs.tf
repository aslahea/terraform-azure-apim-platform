output "id" {
  description = "The ID of the Linux Function App."
  value       = azurerm_linux_function_app.function.id
}

output "name" {
  description = "The name of the Linux Function App."
  value       = azurerm_linux_function_app.function.name
}

output "default_hostname" {
  description = "The default hostname associated with the Function App."
  value       = azurerm_linux_function_app.function.default_hostname
}

output "principal_id" {
  description = "The Principal (Object) ID of the System-Assigned Managed Identity for the Function App."
  value       = azurerm_linux_function_app.function.identity[0].principal_id
}

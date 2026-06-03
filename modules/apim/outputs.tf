output "id" {
  description = "The ID of the API Management Service."
  value       = azurerm_api_management.apim.id
}

output "name" {
  description = "The name of the API Management Service."
  value       = azurerm_api_management.apim.name
}

output "gateway_url" {
  description = "The gateway URL for API Management."
  value       = azurerm_api_management.apim.gateway_url
}

output "public_ip_addresses" {
  description = "The public IP addresses of the API Management Service."
  value       = azurerm_api_management.apim.public_ip_addresses
}

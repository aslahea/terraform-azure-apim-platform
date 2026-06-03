output "id" {
  description = "The ID of the Public IP."
  value       = azurerm_public_ip.pip.id
}

output "ip_address" {
  description = "The actual public IP address."
  value       = azurerm_public_ip.pip.ip_address
}

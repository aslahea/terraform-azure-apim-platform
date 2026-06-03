output "id" {
  description = "The ID of the Network Interface."
  value       = azurerm_network_interface.nic.id
}

output "private_ip_address" {
  description = "The private IP address of the Network Interface."
  value       = azurerm_network_interface.nic.private_ip_address
}

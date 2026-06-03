output "id" {
  description = "The ID of the Virtual Network."
  value       = azurerm_virtual_network.vnet.id
}

output "name" {
  description = "The name of the Virtual Network."
  value       = azurerm_virtual_network.vnet.name
}

output "address_space" {
  description = "The list of address spaces associated with the Virtual Network."
  value       = azurerm_virtual_network.vnet.address_space
}

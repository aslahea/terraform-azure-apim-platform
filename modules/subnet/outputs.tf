output "id" {
  description = "The ID of the Subnet."
  value       = azurerm_subnet.subnet.id
}

output "name" {
  description = "The name of the Subnet."
  value       = azurerm_subnet.subnet.name
}

output "address_prefixes" {
  description = "The address prefixes of the Subnet."
  value       = azurerm_subnet.subnet.address_prefixes
}

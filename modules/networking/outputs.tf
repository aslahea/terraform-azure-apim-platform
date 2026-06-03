output "vnet_id" {
  description = "The ID of the Virtual Network."
  value       = azurerm_virtual_network.vnet.id
}

output "vnet_name" {
  description = "The name of the Virtual Network."
  value       = azurerm_virtual_network.vnet.name
}

output "apim_subnet_id" {
  description = "The ID of the Subnet allocated for API Management."
  value       = azurerm_subnet.apim.id
}

output "apim_subnet_cidr" {
  description = "The CIDR block of the Subnet allocated for API Management."
  value       = azurerm_subnet.apim.address_prefixes[0]
}

output "backend_subnet_id" {
  description = "The ID of the Subnet allocated for the Backend application."
  value       = azurerm_subnet.backend.id
}

output "backend_subnet_cidr" {
  description = "The CIDR block of the Subnet allocated for the Backend application."
  value       = azurerm_subnet.backend.address_prefixes[0]
}

output "pe_subnet_id" {
  description = "The ID of the Subnet allocated for Private Endpoints."
  value       = azurerm_subnet.pe.id
}

output "pe_subnet_cidr" {
  description = "The CIDR block of the Subnet allocated for Private Endpoints."
  value       = azurerm_subnet.pe.address_prefixes[0]
}

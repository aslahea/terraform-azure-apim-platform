output "resource_group_name" {
  description = "The name of the Resource Group."
  value       = azurerm_resource_group.rg.name
}

output "vnet_id" {
  description = "The ID of the Virtual Network."
  value       = module.networking.vnet_id
}

output "apim_subnet_id" {
  description = "The ID of the Subnet allocated for API Management."
  value       = module.networking.apim_subnet_id
}

output "backend_subnet_id" {
  description = "The ID of the Subnet allocated for the Backend application."
  value       = module.networking.backend_subnet_id
}

output "pe_subnet_id" {
  description = "The ID of the Subnet allocated for Private Endpoints."
  value       = module.networking.pe_subnet_id
}

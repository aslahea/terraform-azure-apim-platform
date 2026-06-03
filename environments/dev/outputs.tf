output "resource_group_name" {
  description = "The name of the Resource Group."
  value       = module.resource_group.name
}

output "vnet_id" {
  description = "The ID of the Virtual Network."
  value       = module.virtual_network.id
}

output "apim_subnet_id" {
  description = "The ID of the Subnet allocated for API Management."
  value       = module.subnet_apim.id
}

output "backend_subnet_id" {
  description = "The ID of the Subnet allocated for the Backend application."
  value       = module.subnet_backend.id
}

output "pe_subnet_id" {
  description = "The ID of the Subnet allocated for Private Endpoints."
  value       = module.subnet_pe.id
}

output "resource_group_name" {
  description = "The name of the Resource Group."
  value       = module.resource_group.resource_group_name
}

output "vnet_id" {
  description = "The ID of the Virtual Network."
  value       = module.virtual_network.vnet_id
}

output "apim_subnet_id" {
  description = "The ID of the Subnet allocated for API Management."
  value       = module.apim_subnet.subnet_id
}

output "backend_subnet_id" {
  description = "The ID of the Subnet allocated for the Backend application."
  value       = module.backend_subnet.subnet_id
}

output "pe_subnet_id" {
  description = "The ID of the Subnet allocated for Private Endpoints."
  value       = module.database_subnet.subnet_id
}

output "function_app_name" {
  description = "The name of the backend Function App."
  value       = module.function_app.name
}

output "function_app_hostname" {
  description = "The default hostname of the Function App."
  value       = module.function_app.default_hostname
}

output "function_app_principal_id" {
  description = "The Principal ID of the Function App's System-Assigned Managed Identity."
  value       = module.function_app.principal_id
}

output "cosmosdb_endpoint" {
  description = "The endpoint of the CosmosDB Database Account."
  value       = module.cosmosdb.endpoint
}

output "apim_gateway_url" {
  description = "The gateway URL of the API Management Service."
  value       = module.apim.gateway_url
}

output "apim_public_ip" {
  description = "The public IP addresses of the API Management Service."
  value       = module.apim.public_ip_addresses
}

output "application_insights_connection_string" {
  description = "The connection string for Application Insights."
  value       = module.monitoring.connection_string
  sensitive   = true
}

output "environment" {
  value = var.environment
}

output "location" {
  value = var.location
}

output "project_name" {
  value = var.project_name
}

output "id" {
  description = "The ID of the CosmosDB Account."
  value       = azurerm_cosmosdb_account.db_account.id
}

output "name" {
  description = "The name of the CosmosDB Account."
  value       = azurerm_cosmosdb_account.db_account.name
}

output "endpoint" {
  description = "The endpoint URL of the CosmosDB Account."
  value       = azurerm_cosmosdb_account.db_account.endpoint
}

output "primary_key" {
  description = "The primary key of the CosmosDB Account."
  value       = azurerm_cosmosdb_account.db_account.primary_key
  sensitive   = true
}

output "database_name" {
  description = "The name of the SQL Database created."
  value       = azurerm_cosmosdb_sql_database.db.name
}

output "container_name" {
  description = "The name of the SQL Container created."
  value       = azurerm_cosmosdb_sql_container.container.name
}

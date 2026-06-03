resource "azurerm_storage_account" "sa" {
  name                     = var.storage_account_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type

  # Enterprise Security Settings
  enable_https_traffic_only = true
  min_tls_version           = "TLS1_2"

  tags = var.tags
}

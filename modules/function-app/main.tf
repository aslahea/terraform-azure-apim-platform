resource "azurerm_linux_function_app" "function" {
  name                       = var.function_app_name
  resource_group_name        = var.resource_group_name
  location                   = var.location
  storage_account_name       = var.storage_account_name
  storage_account_access_key = var.storage_account_access_key
  service_plan_id            = var.service_plan_id

  # Establishes Outbound regional VNet Integration 
  virtual_network_subnet_id = var.subnet_id

  # Enable Managed Identity
  identity {
    type = "SystemAssigned"
  }

  site_config {
    ftps_state = "FtpsOnly" # Disable insecure plain FTP

    application_stack {
      node_version   = var.python_version == null ? var.node_version : null
      python_version = var.python_version
    }
  }

  app_settings = var.app_settings
  tags         = var.tags
}

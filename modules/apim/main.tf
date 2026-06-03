# 1. Azure API Management Service
resource "azurerm_api_management" "apim" {
  name                = var.apim_name
  location            = var.location
  resource_group_name = var.resource_group_name
  publisher_name      = var.publisher_name
  publisher_email     = var.publisher_email
  sku_name            = var.sku_name

  # Enable Managed Identity for the API gateway
  identity {
    type = "SystemAssigned"
  }

  # Configures APIM to run inside our Virtual Network (External mode)
  # It will have a public Virtual IP for incoming client requests, 
  # but will sit inside snet-apim for secure private access to snet-backend.
  virtual_network_type = "External"

  virtual_network_configuration {
    subnet_id = var.subnet_id
  }

  protocols {
    enable_http2 = true
  }

  security {
    enable_backend_ssl30  = false
    enable_backend_tls10  = false
    enable_backend_tls11  = false
    enable_frontend_ssl30 = false
    enable_frontend_tls10 = false
    enable_frontend_tls11 = false
  }

  tags = var.tags
}

# 2. Declare Backend target proxy connection settings
resource "azurerm_api_management_backend" "backend" {
  name                = "backend-function-app"
  resource_group_name = var.resource_group_name
  api_management_name = azurerm_api_management.apim.name
  protocol            = "http"
  url                 = var.backend_api_url
  title               = "Backend Function API"
  description         = "Private Backend Function App routed over VNet"
}

# 3. Create a Managed API Interface proxy
resource "azurerm_api_management_api" "api" {
  name                = "backend-api"
  resource_group_name = var.resource_group_name
  api_management_name = azurerm_api_management.apim.name
  revision            = "1"
  display_name        = "Backend Compute Gateway"
  path                = "v1" # Clients will request: https://<apim-ip>/v1/
  protocols           = ["https"]

  import {
    content_format = "swagger-link-json"
    content_value  = "https://raw.githubusercontent.com/OAI/OpenAPI-Specification/main/examples/v2.0/json/petstore-minimal.json"
  }
}

# 4. Attach Rate Limiting Inbound Policy to the API
resource "azurerm_api_management_api_policy" "api_policy" {
  api_name            = azurerm_api_management_api.api.name
  api_management_name = azurerm_api_management.apim.name
  resource_group_name = var.resource_group_name

  xml_content = file("${path.module}/policies/rate-limit.xml")
}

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
    http2_enabled = true
  }

  security {
    backend_ssl30_enabled  = false
    backend_tls10_enabled  = false
    backend_tls11_enabled  = false
    frontend_ssl30_enabled = false
    frontend_tls10_enabled = false
    frontend_tls11_enabled = false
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

# ==========================================
# Variables
# ==========================================
variable "apim_name" {
  description = "The name of the API Management Service. Must be globally unique, lowercase, alphanumeric, 3-50 characters."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group."
  type        = string
}

variable "location" {
  description = "The Azure region where API Management will be created."
  type        = string
}

variable "publisher_name" {
  description = "The publisher name for API Management alerts and emails."
  type        = string
  default     = "Enterprise Platform Team"
}

variable "publisher_email" {
  description = "The publisher contact email."
  type        = string
  default     = "admin@enterprise.com"
}

variable "sku_name" {
  description = "The SKU pricing tier for API Management (e.g. Developer_1, Premium_1)."
  type        = string
  default     = "Developer_1" # Developer SKU is cost-effective and supports VNet integration.
}

variable "subnet_id" {
  description = "The ID of the dedicated Subnet where API Management will be deployed."
  type        = string
  default     = null
}

variable "backend_api_url" {
  description = "The URL of the backend API (e.g. Function App URL) that APIM will proxy to."
  type        = string
}

variable "tags" {
  description = "A mapping of tags to assign to the API Management resources."
  type        = map(string)
  default     = {}
}

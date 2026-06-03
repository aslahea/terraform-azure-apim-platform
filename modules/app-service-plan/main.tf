# Using the modern azurerm_service_plan resource which replaces the deprecated 
# azurerm_app_service_plan. This aligns with latest terraform-azurerm provider patterns.
resource "azurerm_service_plan" "asp" {
  name                = var.plan_name
  resource_group_name = var.resource_group_name
  location            = var.location
  os_type             = var.os_type
  sku_name            = var.sku_name
  tags                = var.tags
}

resource "azurerm_container_registry" "this" {
  name                = replace("${var.prefix}acr${var.random_suffix}", "/[^a-zA-Z0-9]/", "")
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "Basic"
  admin_enabled       = false
  tags                = var.tags
}

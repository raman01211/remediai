resource "azurerm_postgresql_flexible_server" "this" {
  name                = "${var.prefix}-postgresql"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku_name            = var.postgres_sku
  administrator_login    = var.admin_login
  administrator_password = var.admin_password
  storage_mb          = 32768
  version             = "16"
  zone                = "1"

  # Private access
  delegated_subnet_id = var.subnet_id
  private_dns_zone_id = var.private_dns_zone_id

  tags = var.tags
}

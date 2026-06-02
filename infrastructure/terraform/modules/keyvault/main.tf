resource "azurerm_key_vault" "this" {
  name                = replace("${var.prefix}-kv", "/[^a-zA-Z0-9-]/", "")
  location            = var.location
  resource_group_name = var.resource_group_name
  tenant_id           = var.tenant_id
  sku_name            = "standard"

  soft_delete_retention_days = 90
  purge_protection_enabled   = true

  public_network_access_enabled = false

  tags = var.tags
}

resource "azurerm_private_endpoint" "this" {
  name                = "${var.prefix}-kv-pe"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.subnet_id
  tags                = var.tags

  private_service_connection {
    name                           = "${var.prefix}-kv-psc"
    private_connection_resource_id = azurerm_key_vault.this.id
    is_manual_connection           = false
    subresource_names              = ["vault"]
  }

  private_dns_zone_group {
    name                 = "${var.prefix}-kv-dns-zone-group"
    private_dns_zone_ids = [var.private_dns_zone_id]
  }
}

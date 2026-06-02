resource "azurerm_search_service" "this" {
  name                = replace("${var.prefix}-search", "/[^a-zA-Z0-9-]/", "")
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.search_sku
  semantic_search_sku = var.search_sku == "free" ? null : "standard"

  public_network_access_enabled = false

  tags = var.tags
}

resource "azurerm_private_endpoint" "this" {
  name                = "${var.prefix}-search-pe"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.subnet_id
  tags                = var.tags

  private_service_connection {
    name                           = "${var.prefix}-search-psc"
    private_connection_resource_id = azurerm_search_service.this.id
    is_manual_connection           = false
    subresource_names              = ["searchService"]
  }

  private_dns_zone_group {
    name                 = "${var.prefix}-search-dns-zone-group"
    private_dns_zone_ids = [var.private_dns_zone_id]
  }
}

resource "azurerm_servicebus_namespace" "this" {
  name                = "${var.prefix}-sbns"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "Standard"
  tags                = var.tags
}

resource "azurerm_servicebus_topic" "events" {
  name         = "incident-events"
  namespace_id = azurerm_servicebus_namespace.this.id
  enable_partitioning = false
  max_size_in_megabytes = 1024
}

resource "azurerm_servicebus_subscription" "agent_worker" {
  name               = "agent-worker"
  topic_id          = azurerm_servicebus_topic.events.id
  max_delivery_count = 5
  lock_duration      = "PT5M"
}

resource "azurerm_private_endpoint" "this" {
  name                = "${var.prefix}-sb-pe"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.subnet_id
  tags                = var.tags

  private_service_connection {
    name                           = "${var.prefix}-sb-psc"
    private_connection_resource_id = azurerm_servicebus_namespace.this.id
    is_manual_connection           = false
    subresource_names              = ["namespace"]
  }

  private_dns_zone_group {
    name                 = "${var.prefix}-sb-dns-zone-group"
    private_dns_zone_ids = [var.private_dns_zone_id]
  }
}

output "resource_group_name" {
  value = azurerm_resource_group.this.name
}

output "resource_group_id" {
  value = azurerm_resource_group.this.id
}

output "vnet_id" {
  value = azurerm_virtual_network.this.id
}

output "vnet_name" {
  value = azurerm_virtual_network.this.name
}

output "aks_subnet_id" {
  value = azurerm_subnet.aks.id
}

output "postgresql_subnet_id" {
  value = azurerm_subnet.postgresql.id
}

output "redis_subnet_id" {
  value = azurerm_subnet.redis.id
}

output "servicebus_subnet_id" {
  value = azurerm_subnet.servicebus.id
}

output "keyvault_subnet_id" {
  value = azurerm_subnet.keyvault.id
}

output "aisearch_subnet_id" {
  value = azurerm_subnet.aisearch.id
}

output "storage_subnet_id" {
  value = azurerm_subnet.storage.id
}

output "postgresql_dns_zone_id" {
  value = azurerm_private_dns_zone.postgresql.id
}

output "redis_dns_zone_id" {
  value = azurerm_private_dns_zone.redis.id
}

output "servicebus_dns_zone_id" {
  value = azurerm_private_dns_zone.servicebus.id
}

output "keyvault_dns_zone_id" {
  value = azurerm_private_dns_zone.keyvault.id
}

output "redis_dns_zone_name" {
  value = azurerm_private_dns_zone.redis.name
}

output "servicebus_dns_zone_name" {
  value = azurerm_private_dns_zone.servicebus.name
}

output "keyvault_dns_zone_name" {
  value = azurerm_private_dns_zone.keyvault.name
}

output "storage_dns_zone_id" {
  value = azurerm_private_dns_zone.storage_blob.id
}

output "storage_dns_zone_name" {
  value = azurerm_private_dns_zone.storage_blob.name
}

output "search_dns_zone_id" {
  value = azurerm_private_dns_zone.search.id
}

output "search_dns_zone_name" {
  value = azurerm_private_dns_zone.search.name
}

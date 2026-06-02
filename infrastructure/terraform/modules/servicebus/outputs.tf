output "namespace_fqdn" {
  value = azurerm_servicebus_namespace.this.endpoint
}

output "namespace_name" {
  value = azurerm_servicebus_namespace.this.name
}

output "topic_name" {
  value = azurerm_servicebus_topic.events.name
}

output "subscription_name" {
  value = azurerm_servicebus_subscription.agent_worker.name
}

output "namespace_id" {
  value = azurerm_servicebus_namespace.this.id
}

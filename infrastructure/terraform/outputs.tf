output "resource_group_name" {
  value = module.network.resource_group_name
}

output "aks_cluster_name" {
  value = module.aks.cluster_name
}

output "aks_cluster_fqdn" {
  value = module.aks.cluster_fqdn
}

output "aks_oidc_issuer_url" {
  value = module.aks.oidc_issuer_url
}

output "acr_login_server" {
  value = module.acr.login_server
}

output "acr_id" {
  value = module.acr.id
}

output "keyvault_uri" {
  value = module.keyvault.vault_uri
}

output "keyvault_id" {
  value = module.keyvault.vault_id
}

output "postgres_fqdn" {
  value = module.postgresql.fqdn
}

output "postgres_server_name" {
  value = module.postgresql.server_name
}

output "redis_hostname" {
  value = module.redis.hostname
}

output "redis_port" {
  value = module.redis.ssl_port
}

output "servicebus_namespace_fqdn" {
  value = module.servicebus.namespace_fqdn
}

output "servicebus_topic_name" {
  value = module.servicebus.topic_name
}

output "servicebus_subscription_name" {
  value = module.servicebus.subscription_name
}

output "aisearch_endpoint" {
  value = module.aisearch.endpoint
}

output "aisearch_primary_key" {
  value     = module.aisearch.primary_key
  sensitive = true
}

output "storage_account_name" {
  value = module.storage.account_name
}

output "storage_container_name" {
  value = module.storage.container_name
}

output "log_analytics_workspace_id" {
  value = module.monitoring.workspace_id
}

output "application_insights_connection_string" {
  value     = module.monitoring.appinsights_connection_string
  sensitive = true
}

output "vnet_id" {
  value = module.network.vnet_id
}

output "aks_managed_identity_principal_id" {
  value = module.aks.managed_identity_principal_id
}

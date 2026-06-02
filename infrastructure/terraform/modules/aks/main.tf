resource "azurerm_kubernetes_cluster" "this" {
  name                = "${var.prefix}-aks"
  location            = var.location
  resource_group_name = var.resource_group_name
  dns_prefix          = replace("${var.prefix}-aks", "/[^a-zA-Z0-9-]/", "")
  kubernetes_version  = "1.30"
  tags                = var.tags

  default_node_pool {
    name                = "system"
    node_count          = var.aks_node_count
    vm_size             = var.aks_vm_size
    os_disk_size_gb     = 128
    os_disk_type        = "Ephemeral"
    vnet_subnet_id      = var.subnet_id
    zones               = [1, 2, 3]
  }

  identity {
    type = "SystemAssigned"
  }

  oidc_issuer_enabled       = true
  workload_identity_enabled = true

  network_profile {
    network_plugin = "azure"
    network_policy = "calico"
    outbound_type  = "loadBalancer"
    load_balancer_sku = "standard"
  }

  azure_active_directory_role_based_access_control {
    managed            = true
    azure_rbac_enabled = true
  }

  microsoft_defender {
    log_analytics_workspace_id = var.log_analytics_workspace_id
  }

  oms_agent {
    log_analytics_workspace_id = var.log_analytics_workspace_id
  }

  key_vault_secrets_provider {
    secret_rotation_enabled = true
    secret_rotation_interval = "2m"
  }
}

resource "azurerm_kubernetes_cluster_node_pool" "agent" {
  name                  = "agent"
  kubernetes_cluster_id = azurerm_kubernetes_cluster.this.id
  vm_size               = var.aks_vm_size
  enable_auto_scaling   = true
  node_count            = var.aks_agent_min_count
  minimum_node_count    = var.aks_agent_min_count
  maximum_node_count    = var.aks_agent_max_count
  vnet_subnet_id        = var.subnet_id
  os_disk_size_gb       = 128
  os_disk_type          = "Ephemeral"
  zones                 = [1, 2, 3]
  tags                  = var.tags
}

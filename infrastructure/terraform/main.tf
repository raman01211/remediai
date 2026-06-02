terraform {
  required_version = ">= 1.8"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.110"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }

  backend "azurerm" {
    resource_group_name  = "remediai-tfstate-rg"
    storage_account_name = "remediaitfstate"
    container_name       = "tfstate"
    key                  = "remediai.tfstate"
  }
}

provider "azurerm" {
  features {
    key_vault {
      purge_soft_delete_on_destroy    = true
      recover_soft_deleted_key_vaults = true
    }
  }
}

locals {
  name_prefix = "${var.prefix}-${var.environment}"
  tags = {
    Environment = var.environment
    Project     = "RemediAI"
    ManagedBy   = "Terraform"
  }
}

resource "random_id" "suffix" {
  byte_length = 4
}

module "network" {
  source = "./modules/network"

  prefix          = local.name_prefix
  location        = var.location
  tags            = local.tags
  vnet_address_space = var.vnet_address_space
}

module "acr" {
  source = "./modules/acr"

  prefix        = local.name_prefix
  location      = var.location
  resource_group_name = module.network.resource_group_name
  tags          = local.tags
  random_suffix = random_id.suffix.hex
}

module "aks" {
  source = "./modules/aks"

  prefix               = local.name_prefix
  location             = var.location
  resource_group_name  = module.network.resource_group_name
  tags                 = local.tags
  aks_node_count       = var.aks_node_count
  aks_vm_size          = var.aks_vm_size
  aks_agent_min_count  = var.aks_agent_min_count
  aks_agent_max_count  = var.aks_agent_max_count
  log_analytics_workspace_id = module.monitoring.workspace_id
  subnet_id            = module.network.aks_subnet_id
}

module "postgresql" {
  source = "./modules/postgresql"

  prefix        = local.name_prefix
  location      = var.location
  resource_group_name = module.network.resource_group_name
  tags          = local.tags
  postgres_sku  = var.postgres_sku
  admin_login   = var.postgres_admin_login
  admin_password = var.postgres_admin_password
  subnet_id     = module.network.postgresql_subnet_id
  private_dns_zone_id = module.network.postgresql_dns_zone_id
}

module "redis" {
  source = "./modules/redis"

  prefix        = local.name_prefix
  location      = var.location
  resource_group_name = module.network.resource_group_name
  tags          = local.tags
  redis_sku     = var.redis_sku
  subnet_id     = module.network.redis_subnet_id
  private_dns_zone_id = module.network.redis_dns_zone_id
}

module "servicebus" {
  source = "./modules/servicebus"

  prefix        = local.name_prefix
  location      = var.location
  resource_group_name = module.network.resource_group_name
  tags          = local.tags
  subnet_id     = module.network.servicebus_subnet_id
  private_dns_zone_id = module.network.servicebus_dns_zone_id
}

module "keyvault" {
  source = "./modules/keyvault"

  prefix        = local.name_prefix
  location      = var.location
  resource_group_name = module.network.resource_group_name
  tags          = local.tags
  tenant_id     = data.azurerm_client_config.current.tenant_id
  subnet_id     = module.network.keyvault_subnet_id
  private_dns_zone_id = module.network.keyvault_dns_zone_id
}

module "aisearch" {
  source = "./modules/aisearch"

  prefix        = local.name_prefix
  location      = var.location
  resource_group_name = module.network.resource_group_name
  tags          = local.tags
  search_sku    = var.search_sku
  subnet_id     = module.network.aisearch_subnet_id
  private_dns_zone_id = module.network.search_dns_zone_id
}

module "storage" {
  source = "./modules/storage"

  prefix        = local.name_prefix
  location      = var.location
  resource_group_name = module.network.resource_group_name
  tags          = local.tags
  random_suffix = random_id.suffix.hex
  subnet_id     = module.network.storage_subnet_id
  private_dns_zone_id = module.network.storage_dns_zone_id
}

module "monitoring" {
  source = "./modules/monitoring"

  prefix        = local.name_prefix
  location      = var.location
  resource_group_name = module.network.resource_group_name
  tags          = local.tags
}

data "azurerm_client_config" "current" {}

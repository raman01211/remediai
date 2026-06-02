variable "location" {
  type        = string
  default     = "australiaeast"
  description = "Azure region for all resources"
}

variable "prefix" {
  type        = string
  default     = "remediai"
  description = "Prefix applied to all resource names"
}

variable "environment" {
  type        = string
  default     = "dev"
  description = "Environment name (dev/staging/prod)"
}

variable "aks_node_count" {
  type        = number
  default     = 2
  description = "Number of system node pool VMs"
}

variable "aks_vm_size" {
  type        = string
  default     = "Standard_D4s_v3"
  description = "VM SKU for AKS node pools"
}

variable "aks_agent_min_count" {
  type        = number
  default     = 1
  description = "Minimum agent node pool count"
}

variable "aks_agent_max_count" {
  type        = number
  default     = 4
  description = "Maximum agent node pool count"
}

variable "postgres_sku" {
  type        = string
  default     = "Standard_D2s_v3"
  description = "PostgreSQL Flexible Server SKU"
}

variable "postgres_admin_login" {
  type        = string
  default     = "remediai_admin"
  description = "PostgreSQL admin username"
  sensitive   = true
}

variable "postgres_admin_password" {
  type        = string
  description = "PostgreSQL admin password"
  sensitive   = true
}

variable "redis_sku" {
  type        = string
  default     = "C1"
  description = "Redis Cache SKU (C1/Basic, C1/Standard, etc.)"
}

variable "search_sku" {
  type        = string
  default     = "basic"
  description = "Azure AI Search SKU (free/basic/standard)"
}

variable "vnet_address_space" {
  type        = list(string)
  default     = ["10.0.0.0/16"]
  description = "Address space for the VNet"
}

variable "prefix" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "aks_node_count" {
  type = number
}

variable "aks_vm_size" {
  type = string
}

variable "aks_agent_min_count" {
  type = number
}

variable "aks_agent_max_count" {
  type = number
}

variable "log_analytics_workspace_id" {
  type = string
}

variable "subnet_id" {
  type = string
}

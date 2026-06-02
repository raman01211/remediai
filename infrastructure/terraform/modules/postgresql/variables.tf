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

variable "postgres_sku" {
  type = string
}

variable "admin_login" {
  type = string
}

variable "admin_password" {
  type = string
  sensitive = true
}

variable "subnet_id" {
  type = string
}

variable "private_dns_zone_id" {
  type = string
}

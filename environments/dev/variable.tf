variable "rgs" {
  type = map(object({
    name       = string
    location   = string
    managed_by = string
    tags       = map(string)
  }))
}
variable "networks" {

  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    tags                = optional(map(string))
    public_ip_address_ids = optional(list(string), [])
    subnets = optional(list(object({
      name             = string
      address_prefixes = list(string)
    })), [])
  }))
}

variable "public_ips" {
  description = "Map of Public IP configurations"
  type = map(object({
    name                    = string
    resource_group_name     = string
    location                = string
    allocation_method       = string # Static / Dynamic
    sku                     = optional(string, "Standard")
    sku_tier                = optional(string, "Regional")
    zones                   = optional(list(string), [])
    ip_version              = optional(string, "IPv4")
    domain_name_label       = optional(string)
    domain_name_label_scope = optional(string)
    ddos_protection_mode    = optional(string, "VirtualNetworkInherited")
    ddos_protection_plan_id = optional(string)
    edge_zone               = optional(string)
    idle_timeout_in_minutes = optional(number, 4)
    ip_tags                 = optional(map(string), {})
    public_ip_prefix_id     = optional(string)
    reverse_fqdn            = optional(string)
    tags                    = optional(map(string), {})
  }))
}

variable "sql_servers" {
  description = "Map of Azure SQL Servers configuration"
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    admin_username      = string
    admin_password      = string
    tags                = map(string)
  }))
}
variable "sql_databases" {
  type = map(object({
    sql_db_name = string
    server_id   = string
    max_size_gb = number
    tags        = map(string)
  }))
}

variable "key_vaults" {
  type = map(object({
    kv_name            = string
    location           = string
    resource_group_name = string
    vm_admin_username  = string
    vm_admin_password  = string
  }))
}

variable "vms" {
  type = map(object({
    nic_name            = string
    location            = string
    resource_group_name = string
    vnet_name           = string
    subnet_name         = string
    pip_name            = string
    vm_name             = string
    size                = string
    kv_name             = string

    source_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })
  }))
}

variable "nsgs" {
  type = map(object({
    nsg_name            = string
    location            = string
    resource_group_name = string

    security_rule = optional(list(object({
      name                                       = string
      priority                                   = number
      direction                                  = string
      access                                     = string
      protocol                                   = string
      description                                = optional(string)
      source_port_range                          = optional(string)
      destination_port_range                     = optional(string)
      source_address_prefix                      = optional(string)
      destination_address_prefix                 = optional(string)
      source_port_ranges                         = optional(list(string))
      destination_port_ranges                    = optional(list(string))
      source_address_prefixes                    = optional(list(string))
      destination_address_prefixes               = optional(list(string))
      source_application_security_group_ids      = optional(list(string))
      destination_application_security_group_ids = optional(list(string))
    })))
    tags = optional(map(string))
  }))
}

# Variable for Subnet_nsg_association

variable "nic_nsg_assoc" {
  type = map(object({
    nic_id = string
    nsg_id = string
  }))
}


variable "bastion_hosts" {
  type = map(object({
    bastion_name        = string
    location            = string
    resource_group_name = string
    vnet_name           = string
    subnet_prefix       = string   # /26
    pip_name            = string
    tags                = map(string)
  }))
}

variable "cost_center" {}
variable "owner" {}
variable "team_name" {}

variable "storage_accounts" {
  type = map(object(
    {
      name                            = string
      resource_group_name             = string
      location                        = string
      account_tier                    = string
      account_replication_type        = string
      public_network_access_enabled   = optional(bool, false)
      is_hns_enabled                  = optional(bool, true)
      nfsv3_enabled                   = optional(bool, true)
      shared_access_key_enabled       = optional(bool, false)
      min_tls_version                 = optional(string, "TLS1_2")
      allow_nested_items_to_be_public = optional(bool, true)
      default_to_oauth_authentication = optional(bool, false)
      https_traffic_only_enabled      = optional(bool, true)
      access_tier                     = optional(string, "Hot")
  }))
}

locals {
  common_tags = {
    cost_center = var.cost_center
    owner       = var.owner
    team_name   = var.team_name
  }
}






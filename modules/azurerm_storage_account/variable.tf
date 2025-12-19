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

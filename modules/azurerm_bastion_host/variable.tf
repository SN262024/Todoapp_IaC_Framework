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

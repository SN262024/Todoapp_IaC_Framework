variable "key_vaults" {
  type = map(object({
    kv_name            = string
    location           = string
    resource_group_name = string
    vm_admin_username  = string
    vm_admin_password  = string
  }))
}

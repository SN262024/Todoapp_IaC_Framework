variable "nic_nsg_assoc" {
  type = map(object({
    nic_id = string
    nsg_id = string
  }))
}

# resource "azurerm_subnet_network_security_group_association" "subnet_nsg_assoc" {
#   for_each                  = var.subnet_nsg_nic_assoc
#   subnet_id                 = data.azurerm_subnet.subnet[each.key].id
#   network_security_group_id = data.azurerm_network_security_group.nsg[each.key].id
# }
resource "azurerm_network_interface_security_group_association" "nsg_assoc" {
  for_each = var.nic_nsg_assoc

  network_interface_id      = each.value.nic_id
  network_security_group_id = each.value.nsg_id
}

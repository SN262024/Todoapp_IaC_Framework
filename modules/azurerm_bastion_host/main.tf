# 🔹 Bastion Subnet (MANDATORY NAME)
resource "azurerm_subnet" "bastion" {
  for_each = var.bastion_hosts

  name                 = "AzureBastionSubnet"
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.vnet_name
  address_prefixes     = [each.value.subnet_prefix]
}

# 🔹 Public IP for Bastion
resource "azurerm_public_ip" "bastion_pip" {
  for_each = var.bastion_hosts

  name                = each.value.pip_name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location

  allocation_method = "Static"
  sku               = "Standard"

  tags = each.value.tags
}

# 🔹 Bastion Host
resource "azurerm_bastion_host" "bastion" {
  for_each = var.bastion_hosts

  name                = each.value.bastion_name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  sku                 = "Standard"

  ip_configuration {
    name                 = "bastion-ip-config"
    subnet_id            = azurerm_subnet.bastion[each.key].id
    public_ip_address_id = azurerm_public_ip.bastion_pip[each.key].id
  }

  tags = each.value.tags
}

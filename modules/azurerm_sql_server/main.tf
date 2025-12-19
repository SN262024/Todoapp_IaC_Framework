data "azurerm_resource_group" "rg" {
  for_each = var.sql_servers
  name     = each.value.resource_group_name
}

resource "azurerm_mssql_server" "sql_server" {
  for_each = var.sql_servers

  name                         = each.value.name
  resource_group_name          = data.azurerm_resource_group.rg[each.key].name
  location                     = data.azurerm_resource_group.rg[each.key].location
  version                      = "12.0"
  administrator_login          = each.value.admin_username
  administrator_login_password = each.value.admin_password
  minimum_tls_version          = "1.2"

  tags = each.value.tags
}

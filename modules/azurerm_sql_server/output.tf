output "sql_server_names" {
  value = {
    for k, v in azurerm_mssql_server.sql_server :
    k => v.name
  }
}
output "debug_sql_rg" {
  value = {
    for k, v in var.sql_servers :
    k => v.resource_group_name
  }
}


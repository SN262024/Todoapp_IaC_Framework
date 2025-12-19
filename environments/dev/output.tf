output "sql_server_names" {
  value = module.sql_server.sql_server_names
}

# output "key_vault_ids" {
#   value = {
#     for k, v in azurerm_key_vault.kv :
#     k => v.id
#   }
# }

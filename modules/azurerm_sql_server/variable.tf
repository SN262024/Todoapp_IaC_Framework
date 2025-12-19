variable "sql_servers" {
  description = "Map of Azure SQL Servers configuration"
  type = map(object({
    name           = string
    resource_group_name = string
    location       = string
    admin_username = string
    admin_password = string
    tags           = map(string)
  }))
}

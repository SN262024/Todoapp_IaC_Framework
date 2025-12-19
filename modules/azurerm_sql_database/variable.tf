variable "sql_databases" {
  type = map(object({
    sql_db_name = string
    server_id   = string
    max_size_gb = number
    tags        = map(string)
  }))
}

variable "db_child" {
  type = map(object({
    db_name = string
    collation = string
    license_type = string
    max_size_gb = number
    sku_name = string
    enclave_type = string
    msserverdata_name = string
    rg_name = string
    tags = map(string)
  }))
}
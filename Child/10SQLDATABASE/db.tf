resource "azurerm_mssql_database" "database" {
    for_each = var.db_child
  name         = each.value.db_name
  server_id    = data.azurerm_mssql_server.mssqldata[each.key].id
  collation    = each.value.collation
  license_type = each.value.license_type
  max_size_gb  = each.value.max_size_gb
  sku_name     = each.value.sku_name
  enclave_type = each.value.enclave_type

  tags = each.value.tags
}

data "azurerm_mssql_server" "mssqldata" {
    for_each = var.db_child
  name                = each.value.msserverdata_name
  resource_group_name = each.value.rg_name
}
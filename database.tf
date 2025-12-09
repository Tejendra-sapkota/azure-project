resource "azurerm_mssql_server" "sql_primary" {
  name                         = "sql-banking-primary"
  resource_group_name          = azurerm_resource_group.rg_banking.name
  location                     = azurerm_resource_group.rg_banking.location
  version                      = "12.0"
  administrator_login          = "sqladminuser"
  administrator_login_password = "ChangeMeStrong123!" # later move to variable/Key Vault
}
resource "azurerm_mssql_database" "sql_db_core" {
  name        = "db-banking-core"
  server_id   = azurerm_mssql_server.sql_primary.id
  sku_name    = "GP_S_Gen5_2" # General Purpose small SKU
  max_size_gb = 32
}

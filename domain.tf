resource "azurerm_private_dns_zone" "dns_internal" {
  name                = "banking.internal"
  resource_group_name = azurerm_resource_group.rg_banking.name
}

resource "azurerm_private_dns_zone_virtual_network_link" "dns_vnet_link" {
  name                  = "dns-link-vnet-banking"
  resource_group_name   = azurerm_resource_group.rg_banking.name
  private_dns_zone_name = azurerm_private_dns_zone.dns_internal.name
  virtual_network_id    = azurerm_virtual_network.vnet_banking.id
}

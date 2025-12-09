resource "azurerm_public_ip" "pip_firewall" {
  name                = "pip-azfw-prod"
  location            = azurerm_resource_group.rg_banking.location
  resource_group_name = azurerm_resource_group.rg_banking.name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_firewall" "fw_banking" {
  name                = "azfw-banking-prod"
  location            = azurerm_resource_group.rg_banking.location
  resource_group_name = azurerm_resource_group.rg_banking.name
  sku_tier            = "Standard"
  sku_name            = "AZFW_VNet"

  ip_configuration {
    name                 = "configuration"
    subnet_id            = azurerm_subnet.snet_firewall.id
    public_ip_address_id = azurerm_public_ip.pip_firewall.id
  }
}

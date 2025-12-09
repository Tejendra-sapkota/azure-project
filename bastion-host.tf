resource "azurerm_public_ip" "pip_bastion" {
  name                = "pip-bastion-prod"
  location            = azurerm_resource_group.rg_banking.location
  resource_group_name = azurerm_resource_group.rg_banking.name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_bastion_host" "bastion_banking" {
  name                = "bastion-banking-prod"
  location            = azurerm_resource_group.rg_banking.location
  resource_group_name = azurerm_resource_group.rg_banking.name

  ip_configuration {
    name                 = "configuration"
    subnet_id            = azurerm_subnet.snet_bastion.id
    public_ip_address_id = azurerm_public_ip.pip_bastion.id
  }
}

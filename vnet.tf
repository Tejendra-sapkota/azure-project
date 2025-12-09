# Resource group
resource "azurerm_resource_group" "rg_banking" {
  name     = var.rg_name
  location = var.location
}

# NSG for app subnet
resource "azurerm_network_security_group" "nsg_app" {
  name                = "nsg-app-subnet"
  location            = azurerm_resource_group.rg_banking.location
  resource_group_name = azurerm_resource_group.rg_banking.name
}

# Virtual network
resource "azurerm_virtual_network" "vnet_banking" {
  name                = var.vnet_name
  location            = azurerm_resource_group.rg_banking.location
  resource_group_name = azurerm_resource_group.rg_banking.name
  address_space       = var.vnet_address_space
  dns_servers         = ["10.0.0.4", "10.0.0.5"]

  tags = {
    environment = "Production"
  }
}

# Subnet 1
resource "azurerm_subnet" "subnet1" {
  name                 = "snet-frontend"
  resource_group_name  = azurerm_resource_group.rg_banking.name
  virtual_network_name = azurerm_virtual_network.vnet_banking.name
  address_prefixes     = var.subnet_frontend_cidr
}

# Subnet 2 (app subnet)
resource "azurerm_subnet" "subnet2" {
  name                 = "snet-app"
  resource_group_name  = azurerm_resource_group.rg_banking.name
  virtual_network_name = azurerm_virtual_network.vnet_banking.name
  address_prefixes     = var.subnet_app_cidr
}

# Associate NSG with subnet2
resource "azurerm_subnet_network_security_group_association" "subnet2_nsg" {
  subnet_id                 = azurerm_subnet.subnet2.id
  network_security_group_id = azurerm_network_security_group.nsg_app.id
}
# Firewall subnet (required name)
resource "azurerm_subnet" "snet_firewall" {
  name                 = "AzureFirewallSubnet"
  resource_group_name  = azurerm_resource_group.rg_banking.name
  virtual_network_name = azurerm_virtual_network.vnet_banking.name
  address_prefixes     = var.subnet_firewall_cidr
}

# Bastion subnet 
resource "azurerm_subnet" "snet_bastion" {
  name                 = "AzureBastionSubnet"
  resource_group_name  = azurerm_resource_group.rg_banking.name
  virtual_network_name = azurerm_virtual_network.vnet_banking.name
  address_prefixes     = var.subnet_bastion_cidr
}

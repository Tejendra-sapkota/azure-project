resource "azurerm_public_ip" "pip_frontend_lb" {
  name                = "pip-lb-frontend-prod"
  location            = azurerm_resource_group.rg_banking.location
  resource_group_name = azurerm_resource_group.rg_banking.name
  allocation_method   = "Static"
  sku                 = "Standard"
}

# Internet-facing load balancer for web tier
resource "azurerm_lb" "lb_frontend" {
  name                = "lb-frontend-prod"
  location            = azurerm_resource_group.rg_banking.location
  resource_group_name = azurerm_resource_group.rg_banking.name
  sku                 = "Standard"

  frontend_ip_configuration {
    name                 = "frontend-ip"
    public_ip_address_id = azurerm_public_ip.pip_frontend_lb.id
  }
}

resource "azurerm_lb_backend_address_pool" "lb_frontend_pool" {
  name            = "lb-frontend-backend-pool"
  loadbalancer_id = azurerm_lb.lb_frontend.id
}

# Internal load balancer for app tier
resource "azurerm_lb" "lb_app" {
  name                = "lb-app-internal-prod"
  location            = azurerm_resource_group.rg_banking.location
  resource_group_name = azurerm_resource_group.rg_banking.name
  sku                 = "Standard"

  frontend_ip_configuration {
    name                          = "app-frontend-ip"
    subnet_id                     = azurerm_subnet.subnet2.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_lb_backend_address_pool" "lb_app_pool" {
  name            = "lb-app-backend-pool"
  loadbalancer_id = azurerm_lb.lb_app.id
}

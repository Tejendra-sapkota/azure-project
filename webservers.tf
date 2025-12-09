resource "azurerm_windows_virtual_machine_scale_set" "vmss_web" {
  name                = "vmss-web-prod"
  location            = azurerm_resource_group.rg_banking.location
  resource_group_name = azurerm_resource_group.rg_banking.name
  sku                 = "Standard_B2ms"
  instances           = 2
  admin_username      = "azureadmin"
  admin_password      = "ChangeMe123!" # later move to var / key vault

  network_interface {
    name    = "web-nic"
    primary = true

    ip_configuration {
      name                                   = "web-ipconfig"
      subnet_id                              = azurerm_subnet.subnet1.id
      load_balancer_backend_address_pool_ids = [azurerm_lb_backend_address_pool.lb_frontend_pool.id]
    }
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2019-Datacenter"
    version   = "latest"
  }

  upgrade_mode = "Manual"
}

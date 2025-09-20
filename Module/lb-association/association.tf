resource "azurerm_network_interface_backend_address_pool_association" "example" {
  network_interface_id    = azurerm_network_interface.example.id
  ip_configuration_name   = "internal"
  backend_address_pool_id = azurerm_lb_backend_address_pool.example.id
}

data "azurerm_network_interface" "example" {
  name                = var.nic-name
  resource_group_name = var.rg-name
}

data "azurerm_lb" "example" {
  name                = var.lb-name
  resource_group_name = var.rg-name
}

data "azurerm_lb_backend_address_pool" "example" {
  name            = var.bp-name
  loadbalancer_id = data.azurerm_lb.example.id
}


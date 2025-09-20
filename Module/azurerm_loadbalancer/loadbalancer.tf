resource "azurerm_lb" "example" {
  name                = "tushar-loadbalancer"
  location            = "central india"
  resource_group_name = "tushar-rg"

  frontend_ip_configuration {
    name                 = "PublicIPAddress"
    public_ip_address_id = azurerm_public_ip.example.id
  }
}
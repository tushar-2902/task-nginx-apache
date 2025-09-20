resource "azurerm_network_interface" "example" {
  name                = var.nic-name
  location            = var.location
  resource_group_name = var.rg-name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.example.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "example" {
  name                = var.vm-name
  resource_group_name = var.rg-name
  location            = var.location
  size                = "Standard_F2"
  admin_username      = "admin-user"
  admin_password = "admin-password"
  disable_password_authentication = false
  network_interface_ids = [
    azurerm_network_interface.example.id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

    custom_data = base64encode(<<EOF
#!/bin/bash
apt-get update -y
apt-get install -y nginx
apt-get install -y apache2
apt-get install -y nginx software-properties-common
apt-get install -y certbot python3-certbot-nginx
echo '<h1>Hello from Nginx VM</h1>' > /var/www/html/index.html
echo '{"message": "Hello from Nginx custom endpoint"}' > /var/www/html/custom.json
echo '<h1>Hello from Apache VM</h1>' > /var/www/html/index.html
echo '{"message": "Hello from Apache custom endpoint"}' > /var/www/html/custom.json
systemctl restart apache2
EOF
  )

}




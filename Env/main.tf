module "rg" {
  source = "../Module/resource_group"
  rg-name = "tushar-rg"
  location = "centeral India"
}

module "vnet" {
depends_on = [ module.rg ]
  source = "../Module/virtual_network"
  vnet-name = "tushar-vnet"
  nsg-name = "tushar-nsg"
  location = "centeral India"
  rg-name = "tushar-rg"

}

module "sb" {
  depends_on = [ module.vnet ]
  source = "../Module/subnet"
  sb-name = "tushar-sb"
  rg-name = "tushar-rg"
   vnet-name = "tushar-vnet"

}

module "pip" {
  depends_on = [ module.rg ]
  source = "../Module/public_ip"
  pip-name = "tushar-lb-pip"
   rg-name = "tushar-rg"
   location = "centeral India"

}

module "vm-1" {
    depends_on = [ module.sb ]
  source = "../Module/virtual_machine"
  nic-name = "tushar-nic-1"
  vm-name = "tushar-vm-1"
  rg-name = "tushar-rg"
  location = "centeral India"
  sb-name = "tushar-sb"
  vn-name = "tushar-vnet"

}

module "vm-2" {
    depends_on = [ module.sb ]
  source = "../Module/virtual_machine"
  nic-name = "tushar-nic-2"
  vm-name = "tushar-vm-2"
  rg-name = "tushar-rg"
  location = "centeral India"
  sb-name = "tushar-sb"
  vn-name = "tushar-vnet"

}

module "loadbalancer" {
    depends_on = [ module.vm-1,module.vm-2,module.pip ]
  source = "../Module/azurerm_loadbalancer"
}

module "vm-1-join" {
    depends_on = [ module.loadbalancer ]
  source = "../Module/lb-association"
  nic-name = "tushar-nic-1"
  rg-name = "tushar-rg"
  lb-name="tushar-loadbalancer"
  bp-name="tushar-backened-pool"
}

module "vm-2-join" {
    depends_on = [ module.loadbalancer ]
  source = "../Module/lb-association"
  nic-name = "tushar-nic-2"
  rg-name = "tushar-rg"
  lb-name="tushar-loadbalancer"
  bp-name="tushar-backened-pool"
}
resource_group = {
  rg1 = {
    name     = "asmit1"
    location = "centralindia"

  }
}

virtual_network = {
  vnet1 = {
    name                = "vnet1"
    location            = "centralindia"
    resource_group_name = "asmit1"
    address_space       = ["10.0.0.0/16"]

  }
}

subnet = {
  frontedsub = {
    name                 = "frontsub"
    virtual_network_name = "vnet1"
    resource_group_name  = "asmit1"
    address_prefixes     = ["10.0.1.0/24"]

  }
  backendsub = {
    name                 = "backsub"
    virtual_network_name = "vnet1"
    resource_group_name  = "asmit1"
    address_prefixes     = ["10.0.2.0/24"]

  }

  bastion = {
    name                 = "AzureBastionSubnet"
    virtual_network_name = "vnet1"
    resource_group_name  = "asmit1"
    address_prefixes     = ["10.0.3.0/26"]

  }
 application = {
    name                 = "gateway1"
    virtual_network_name = "vnet1"
    resource_group_name  = "asmit1"
    address_prefixes     = ["10.0.4.0/26"]

  }
}

public_ip = {
  public3 = {
    name                = "asmitip3"
    resource_group_name = "asmit1"
    location            = "centralindia"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
  public4 = {
    name                = "asmitip4"
    resource_group_name = "asmit1"
    location            = "centralindia"
    allocation_method   = "Static"
    sku                 = "Standard"
  }

}

bastion_host = {
  bastion1 = {
    name                  = "asmitbastion"
    location              = "centralindia"
    resource_group_name   = "asmit1"
    ip_configuration_name = "configuration"
    subnet_name           = "AzureBastionSubnet"
    virtual_network_name  = "vnet1"
    public_ip_name        = "asmitip3"
  }
}

network_interface = {
  nic1 = {
    name                          = "frontednic"
    location                      = "centralindia"
    resource_group_name           = "asmit1"
    subnet_name                   = "frontsub"
    virtual_network_name          = "vnet1"
    ip_configuration_name         = "internal"
    private_ip_address_allocation = "Dynamic"
  }
  nic2 = {
    name                          = "backendsubnic"
    location                      = "centralindia"
    resource_group_name           = "asmit1"
    subnet_name                   = "backsub"
    virtual_network_name          = "vnet1"
    ip_configuration_name         = "internal"
    private_ip_address_allocation = "Dynamic"
  }
}

virtual_machine = {
  vm1 = {
    name                   = "vm01"
    location               = "centralindia"
    resource_group_name    = "asmit1"
    network_interface_name = "frontednic"
    vm_size                = "Standard_E2s_v3"
    admin_username         = "vm01"
    admin_password         = "asmit@123456"
    publisher              = "Canonical"
    offer                  = "0001-com-ubuntu-server-jammy"
    sku                    = "22_04-lts"
    version                = "latest"
    os_disk_name           = "myosdisk1"
    caching                = "ReadWrite"
    create_option          = "FromImage"
    managed_disk_type      = "Standard_LRS"
    computer_name          = "hostname"

  }

  vm2 = {
    name                   = "vm02"
    location               = "centralindia"
    resource_group_name    = "asmit1"
    network_interface_name = "backendsubnic"
    vm_size                = "Standard_D2s_v3"
    admin_username         = "vm02"
    admin_password         = "asmit@123456"
    publisher              = "Canonical"
    offer                  = "0001-com-ubuntu-server-jammy"
    sku                    = "22_04-lts"
    version                = "latest"
    os_disk_name           = "myosdisk2"
    caching                = "ReadWrite"
    create_option          = "FromImage"
    managed_disk_type      = "Standard_LRS"
    computer_name          = "hostname2"

  }

}

nat_gateway = {
  nat1 = {
    name                    = "gateway"
    location                = "centralindia"
    resource_group_name     = "asmit1"
    sku_name                = "Standard"
    idle_timeout_in_minutes = 10
    zones                   = ["1"]
  }
}

nat_gateway_association = {
  assoc1 = {
    resource_group_name  = "asmit1"
    virtual_network_name = "vnet1"
    subnet_name          = "frontsub"
    nat_gateway_name     = "gateway"
  }

  assoc2 = {
    resource_group_name  = "asmit1"
    virtual_network_name = "vnet1"
    subnet_name          = "backsub"
    nat_gateway_name     = "gateway"
  }
}
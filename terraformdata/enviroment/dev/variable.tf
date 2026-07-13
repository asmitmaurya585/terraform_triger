variable "resource_group" {}
variable "virtual_network" {}
variable "subnet" {}
variable "public_ip" {}
variable "network_interface" {
  type = map(object({
    name                          = string
    location                      = string
    resource_group_name           = string
    subnet_name                   = string
    virtual_network_name          = string
    ip_configuration_name         = string
    private_ip_address_allocation = string
  
  }))
}

variable "virtual_machine" {
  type = map(object({
    name                   = string
    location               = string
    resource_group_name    = string
    network_interface_name = string
    vm_size                = string
    admin_username         = string
    admin_password         = string
    publisher              = string
    offer                  = string
    sku                    = string
    version                = string
    os_disk_name           = string
    caching                = string
    create_option          = string
    managed_disk_type      = string
    computer_name          = string

  }))
}

variable "bastion_host" {
  type = map(object({
    name                  = string
    location              = string
    resource_group_name   = string
    ip_configuration_name = string
    subnet_name           = string
    virtual_network_name  = string
    public_ip_name        = string
  }))
}

variable "nat_gateway" {}

variable "nat_gateway_association" {
  type = map(object({
    resource_group_name  = string
    virtual_network_name = string
    subnet_name          = string
    nat_gateway_name     = string
  }))
}
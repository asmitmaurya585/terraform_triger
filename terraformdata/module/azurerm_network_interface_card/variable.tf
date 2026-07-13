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

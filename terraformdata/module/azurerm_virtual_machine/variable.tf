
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
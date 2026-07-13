variable "nat_gateway_association" {
  type = map(object({
    resource_group_name  = string
    virtual_network_name = string
    subnet_name          = string
    nat_gateway_name     = string
  }))
}

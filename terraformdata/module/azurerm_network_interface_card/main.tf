resource "azurerm_network_interface" "asmit" {
for_each = var.network_interface
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = each.value.ip_configuration_name
    subnet_id                     = data.azurerm_subnet.asmit[each.key].id
    private_ip_address_allocation = each.value.private_ip_address_allocation
    
  }
}
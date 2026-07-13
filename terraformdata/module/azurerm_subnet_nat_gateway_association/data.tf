data "azurerm_subnet" "asmit" {
  for_each = var.nat_gateway_association

  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

data "azurerm_nat_gateway" "asmit" {
  for_each = var.nat_gateway_association

  name                = each.value.nat_gateway_name
  resource_group_name = each.value.resource_group_name
}
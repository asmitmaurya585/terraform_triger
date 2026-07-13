resource "azurerm_subnet_nat_gateway_association" "asmit" {
  for_each = var.nat_gateway_association

  subnet_id      = data.azurerm_subnet.asmit[each.key].id
  nat_gateway_id = data.azurerm_nat_gateway.asmit[each.key].id
}
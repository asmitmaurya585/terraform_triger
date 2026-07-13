resource "azurerm_nat_gateway" "example" {
for_each = var.nat_gateway
  name                    = each.value.name
  location                = each.value.location
  resource_group_name     = each.value.resource_group_name
  sku_name                = each.value.sku_name
  idle_timeout_in_minutes = each.value.idle_timeout_in_minutes
  zones                   =    each.value.zones
}


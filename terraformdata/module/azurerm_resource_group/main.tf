
resource "azurerm_resource_group" "asmit" {
for_each = var.resource_group
  name     = each.value.name
  location = each.value.location
}
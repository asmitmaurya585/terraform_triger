data "azurerm_network_interface" "network_interface" {
for_each = var.virtual_machine

   name                 = each.value.network_interface_name
   resource_group_name  = each.value.resource_group_name

}

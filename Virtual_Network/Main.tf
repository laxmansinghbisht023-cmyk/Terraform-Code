resource "azurerm_virtual_network" "name" {
    for_each = var.vnetlax
    name = each.value.name
    resource_group_name = each.value.resource_group_name
    location = each.value.location
    address_space = each.value.address_space
  
}
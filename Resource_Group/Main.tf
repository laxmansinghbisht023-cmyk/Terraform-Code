resource "azurerm_resource_group" "name" {
    for_each=var.rglax
    name = each.value.name
    location = each.value.location
  
}
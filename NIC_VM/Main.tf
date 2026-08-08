resource "azurerm_network_interface" "name" {
    for_each = var.niclax
    name = each.value.name
    location = each.value.location
    resource_group_name = each.value.resource_group_name

    ip_configuration {
      name= each.value.ip_configuration_name
      subnet_id = data.azurerm_subnet.datasubnet[each.key].id
      public_ip_address_id = data.azurerm_public_ip.datapublicip[each.key].id
      private_ip_address_allocation = "Dynamic"
    }
}
data "azurerm_subnet" "datasubnet"{
    for_each = var.niclax
    name = each.value.subnet_name
    virtual_network_name = each.value.virtual_network_name
    resource_group_name = each.value.resource_group_name
}

data "azurerm_public_ip" "datapublicip"{
    for_each = var.niclax
    name = each.value.public_name
    resource_group_name = each.value.resource_group_name
}
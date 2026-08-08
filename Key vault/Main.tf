# resource "azurerm_key_vault" "name" {
#     for_each = var.keyvault
#     name=each.value.name_kv
#     location = each.value.location
#     tenant_id = data.azurerm_client_config.current.tenant_id
#     sku_name = each.value.sku_name
#     resource_group_name = each.value.resource_group_name
#   }
# resource "azurerm_key_vault_secret" "name" {
# for_each = var.keyvault
# name=  each.value.name_ks
# value = "Lachhu@1234"
# key_vault_id = data.azurerm_key_vault.name[each.key].id
# }
# data "azurerm_key_vault" "name" {
#     for_each = var.keyvault
#     name                = each.value.name_kv
#   resource_group_name = each.value.resource_group_name

# }

# data "azurerm_client_config" "current" {}
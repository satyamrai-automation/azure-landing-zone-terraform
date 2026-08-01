data "azurerm_subnet" "this_subnet" {
  for_each             = var.nsg_associations
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.resource_group_name
}

data "azurerm_network_security_group" "this_nsg" {
  for_each            = var.nsg_associations
  name                = each.value.nsg_name
  resource_group_name = each.value.resource_group_name
}

resource "azurerm_subnet_network_security_group_association" "this_assoc" {
  for_each                  = var.nsg_associations
  subnet_id                 = data.azurerm_subnet.this_subnet[each.key].id
  network_security_group_id = data.azurerm_network_security_group.this_nsg[each.key].id
}

data "azurerm_network_interface" "nic" {
  for_each = {
    vm1 = "frontend-nic-1"
    vm2 = "frontend-nic-2"

  }
  name                = each.value
  resource_group_name = "Infra_RG11"
}


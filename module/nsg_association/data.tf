data "azurerm_subnet" "subnet" {
  name                 = "frontend-subnet"
  virtual_network_name = "frontend-vnet"
  resource_group_name  = "Infra_RG11"
}

data "azurerm_network_security_group" "nsg" {
  name                = "frontend-nsg"
  resource_group_name = "Infra_RG11"
}
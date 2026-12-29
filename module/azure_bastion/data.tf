data "azurerm_subnet" "subnet" {
  name                 = "AzureBastionSubnet"
  virtual_network_name = "frontend-vnet"
  resource_group_name  = "Infra_RG11"
}

data "azurerm_public_ip" "pip" {
  name                = "frontend-pip"
  resource_group_name = "Infra_RG11"
}
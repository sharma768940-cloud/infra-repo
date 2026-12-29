rgs_detail = {
  "rg1" = {
    name     = "Infra_RG11"
    location = "Central India"
  }
   "rg2" = {
    name     = "Infra_RG12"
    location = "Central India"
  }
  "rg3" = {
    name     = "Infra_RG13"
    location = "Central India"
  }
"rg4" = {
    name     = "Infra_RG14"
    location = "Central India"
  }
  
  "rg5" = {
    name     = "Infra_RG15"
    location = "Central India"
  }
}


stgs_detail = {
  stg1 = {

    name                          = "storageaccount131"
    resource_group_name           = "Infra_RG11"
    location                      = "Central India"
    account_tier                  = "Standard"
    account_replication_type      = "GRS"
    public_network_access_enabled = true
    is_hns_enabled                = "false"
    nfsv3_enabled                 = "false"
    shared_access_key_enabled     = "false"
  }

  stg2 = {

    name                     = "storageaccount151"
    resource_group_name      = "Infra_RG11"
    location                 = "Central India"
    account_tier             = "Standard"
    account_replication_type = "GRS"

  }
}



vnet_detail = {
  "vnet1" = {
    name                = "frontend-vnet"
    location            = "Central India"
    resource_group_name = "Infra_RG11"
    address_space       = ["10.0.0.0/16"]
  }
}

subnet_detail = {
  subnet1 = {
    name                 = "frontend-subnet"
    resource_group_name  = "Infra_RG11"
    virtual_network_name = "frontend-vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
  subnet2 = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "Infra_RG11"
    virtual_network_name = "frontend-vnet"
    address_prefixes     = ["10.0.2.0/27"]
  }
}
nic_detail = {
  "nic1" = {
    name                          = "frontend-nic-1"
    location                      = "Central India"
    resource_group_name           = "Infra_RG11"
    ip_name                       = "internal"
    private_ip_address_allocation = "Dynamic"
  }

  "nic2" = {
    name                          = "frontend-nic-2"
    location                      = "Central India"
    resource_group_name           = "Infra_RG11"
    ip_name                       = "internal"
    private_ip_address_allocation = "Dynamic"
  }
}
nsg_detail = {
  "nsg1" = {
    name                = "frontend-nsg"
    location            = "Central India"
    resource_group_name = "Infra_RG11"

  }
}
vm_detail = {
  "vm1" = {
    name                            = "frontend-vm-1"
    resource_group_name             = "Infra_RG11"
    location                        = "Central India"
    size                            = "Standard_F2"
    admin_username                  = "adminuser"
    admin_password                  = "Avaya@12345"
    disable_password_authentication = "false"
    caching                         = "ReadWrite"
    storage_account_type            = "Standard_LRS"
    publisher                       = "Canonical"
    offer                           = "0001-com-ubuntu-server-jammy"
    sku                             = "22_04-lts"
    version                         = "latest"
  }

  "vm2" = {
    name                            = "frontend-vm-2"
    resource_group_name             = "Infra_RG11"
    location                        = "Central India"
    size                            = "Standard_F2"
    admin_username                  = "adminuser"
    admin_password                  = "adminuser@123"
    disable_password_authentication = "false"
    caching                         = "ReadWrite"
    storage_account_type            = "Standard_LRS"
    publisher                       = "Canonical"
    offer                           = "0001-com-ubuntu-server-jammy"
    sku                             = "22_04-lts"
    version                         = "latest"
  }
}
pip_detail = {
  "name" = {
    name                = "frontend-pip"
    resource_group_name = "Infra_RG11"
    location            = "Central India"
    allocation_method   = "Static"
  }
}



bastion_host_detail = {
  "bastion_host" = {
    name                = "frontend_bastion"
    location            = "Central India"
    resource_group_name = "Infra_RG11"
    bastion_ip_name     = "dev-config"
  }
}

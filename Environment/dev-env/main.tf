module "rg_module" {
  source = "../../module/resource_group"
  rgs    = var.rgs_detail
}
module "stg_module" {
  source = "../../module/storage_account"
  stgs   = var.stgs_detail
}


module "vnet_module" {
  depends_on      = [module.rg_module]
  source          = "../../module/virtual_net"
  virtual_network = var.vnet_detail
}

module "subnet_module" {
  depends_on = [module.rg_module, module.vnet_module]
  source     = "../../module/subnet"
  subnet     = var.subnet_detail
}

module "nic_module" {
  depends_on        = [module.rg_module, module.subnet_module]
  source            = "../../module/nic"
  network_interface = var.nic_detail
}

module "nsg_module" {
  depends_on = [ module.subnet_module ]

  source = "../../module/nsg"
  nsg    = var.nsg_detail
}

module "vm_module" {
  depends_on      = [module.rg_module, module.nic_module, module.subnet_module]
  source          = "../../module/vm"
  virtual_machine = var.vm_detail
}

module "pip_module" {
  depends_on = [module.rg_module]
  source     = "../../module/public_ip"
  public_ip  = var.pip_detail
}

module "bastion_module" {
  depends_on   = [module.pip_module, module.subnet_module]
  source       = "../../module/azure_bastion"
  bastion_host = var.bastion_host_detail
}

module "nsg_association_detail" {
  depends_on = [module.subnet_module]
  source     = "../../module/nsg_association"
}

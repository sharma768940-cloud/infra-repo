variable "rgs_detail" {
  type        = map(map(string))
  description = "name of the resourec group"
}
variable "stgs_detail" {
  type = map(object({
    name                          = string
    resource_group_name           = string
    location                      = string
    account_tier                  = string
    account_replication_type      = string
    public_network_access_enabled = optional(bool, true)
    is_hns_enabled                = optional(bool, true)
    nfsv3_enabled                 = optional(bool, true)
    shared_access_key_enabled     = optional(bool, true)
  }))
}


variable "vnet_detail" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))

  description = "vnet details"
}

variable "subnet_detail" {
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
  description = "subnet detail"
}

variable "nic_detail" {
  type        = map(map(string))
  description = "nic detail"
}

variable "nsg_detail" {
type = map(map(string))
  description = "nsg detail"
}

variable "vm_detail" {
  type        = map(map(string))
  description = "vm detail"
}

variable "pip_detail" {
  type = map(map(string))

  description = "pip detail"
}

variable "bastion_host_detail" {
  type        = map(map(string))
  description = "bastion_host detail"
}
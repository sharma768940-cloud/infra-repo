# locals {
#   comman_tags = {
#     cost_center = var.cost_center
#     owner       = var.owner
#     team_name   = var.team_name
#   }
# }
# variable "cost_center" {}
# variable "owner" {}
# variable "team_name" {}

# cost_center = "prime_01"
# owner       = "chintu028"
# team_name   = "prime team"


resource "azurerm_storage_account" "storage" {
  for_each                      = var.stgs
  name                          = each.value.name
  resource_group_name           = each.value.resource_group_name
  location                      = each.value.location
  account_tier                  = each.value.account_tier
  account_replication_type      = each.value.account_replication_type
  public_network_access_enabled = each.value.public_network_access_enabled
  is_hns_enabled                = each.value.is_hns_enabled
  nfsv3_enabled                 = each.value.nfsv3_enabled
  shared_access_key_enabled     = each.value.shared_access_key_enabled
  # tags                          = local.comman_tags
}

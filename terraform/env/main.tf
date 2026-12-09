module "uat_storage" {
  source                   = "../../modules/storage"
  storage_account_name     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.uat.name
  location                 = azurerm_resource_group.uat.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  pe_subnet_id             = module.uat_network.pe_subnet_id
  blob_dns_zone_id         = module.uat_network.blob_dns_zone_id
}

module "resource_group" {
  source = "../../modules/azurerm_resource_group"
  rgs = var.rgs
  
}
module "storage_account" {
  depends_on = [ module.resource_group ]
  source = "../../modules/azurerm_storage_account"
  storage_accounts = var.storage_accounts
  cost_center = var.cost_center
  owner = var.owner
  team_name = var.team_name
}

module "networking" {
  depends_on = [ module.resource_group ]
  source = "../../modules/azurerm_networking"
  networks = var.networks
}
module "public_ip" {
  depends_on = [ module.resource_group ]
  source = "../../modules/azurerm_public_ip"
  public_ips = var.public_ips
}

module "sql_server" {
  depends_on = [ module.resource_group ]
  source = "../../modules/azurerm_sql_server"
  sql_servers = var.sql_servers
}

module "sql_databases" {
  depends_on = [ module.sql_server ]
  source = "../../modules/azurerm_sql_database"
  sql_databases = var.sql_databases
}

module "key_vaults" {
  depends_on = [ module.resource_group ]
  source = "../../modules/azurerm_key_vault"
  key_vaults = var.key_vaults
  
}

module "compute" {
  depends_on = [ module.networking, module.public_ip, module.key_vaults ] 
  source = "../../modules/azurerm_compute"  
  vms = var.vms
}

module "nsg" {
  depends_on = [ module.resource_group ]
  source = "../../modules/azurerm_network_security_group"
  nsgs = var.nsgs

} 
module "nic_nsg_assoc" {
  source = "../../modules/azurerm_subnet_nsg_nic_association"

  nic_nsg_assoc = {
    vm1 = {
      nic_id = module.compute.nic_ids["vm1"]
      nsg_id = module.nsg.nsg_ids["nsg1"]
    }
  }
}


module "bastion_hosts" {
  source = "../../modules/azurerm_bastion_host"
  bastion_hosts = var.bastion_hosts
}

module "resource_group" {
  source = "../../modules/resource_group"
  rgs    = var.rgs
}

module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../modules/virtual_network"
  vnets      = var.vnets
}

module "subnets" {
  depends_on = [module.resource_group, module.virtual_network]
  source     = "../../modules/Subnet"
  subnets    = var.subnets
}

module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../modules/public_ip"
  pips       = var.pips
}

module "virtual_machine" {
  depends_on = [module.resource_group, module.virtual_network, module.public_ip, module.subnets]
  source     = "../../modules/virtual_machine"
  vms        = var.vms
}

module "nsg" {
  depends_on = [module.resource_group]
  source     = "../../modules/nsg"
  nsgs       = var.nsgs
}

module "nsg_association" {
  depends_on       = [module.subnets, module.nsg]
  source           = "../../modules/nsg_association"
  nsg_associations = var.nsg_associations
}

module "bastion" {
  depends_on = [module.subnets, module.public_ip]
  source     = "../../modules/bastion"
  bastions   = var.bastions
}

module "app_gateway" {
  depends_on   = [module.subnets, module.public_ip]
  source       = "../../modules/app_gateway"
  app_gateways = var.app_gateways
}
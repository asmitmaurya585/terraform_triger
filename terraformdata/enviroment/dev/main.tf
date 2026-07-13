module "resource_group" {
  source         = "../../module/azurerm_resource_group"
  resource_group = var.resource_group
}

module "virtual_network" {
  depends_on      = [module.resource_group]
  source          = "../../module/azurerm_virtual_network"
  virtual_network = var.virtual_network
}

module "subnet" {
  depends_on = [module.virtual_network]
  source     = "../../module/azurerm_subnet"
  subnet     = var.subnet
}

module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../module/azurerm_public_ip"
  public_ip  = var.public_ip
}

module "bastion_host" {
  depends_on   = [module.subnet, module.public_ip]
  source       = "../../module/azurerm_bastion_host"
  bastion_host = var.bastion_host
}

module "network_interface" {
  depends_on        = [module.subnet, module.public_ip]
  source            = "../../module/azurerm_network_interface_card"
  network_interface = var.network_interface
}

module "virtual_machine" {
  depends_on      = [module.network_interface]
  source          = "../../module/azurerm_virtual_machine"
  virtual_machine = var.virtual_machine
}

module "nat_gateway" {
  depends_on  = [module.public_ip]
  source      = "../../module/azurerm_nat_gateway"
  nat_gateway = var.nat_gateway
}

module "nat_gateway_public_ip_association" {
  depends_on              = [module.nat_gateway, module.subnet]
  source                  = "../../module/azurerm_subnet_nat_gateway_association"
  nat_gateway_association = var.nat_gateway_association
}
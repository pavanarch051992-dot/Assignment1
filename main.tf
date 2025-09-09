provider "azurerm" {
  features {}
}

module "network" {
  source = "./modules/network"
}

module "nsg" {
  source = "./modules/nsg"
}

module "vm" {
  source = "./modules/vm"
  network_interface_id = module.network.network_interface_id
  nsg_id = module.nsg.nsg_id
}

output "vm_id" {
  value = module.vm.vm_id
}

output "public_ip" {
  value = module.network.public_ip
}
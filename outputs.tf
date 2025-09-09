output "vm_id" {
  value = module.vm.vm_id
}

output "vm_public_ip" {
  value = module.vm.public_ip
}

output "nsg_id" {
  value = module.nsg.nsg_id
}

output "vnet_id" {
  value = module.network.vnet_id
}

output "subnet_id" {
  value = module.network.subnet_id
}
output "vnet_id" {
  value = module.network.vnet_id
}

output "subnet_ids" {
  value = module.network.subnet_ids
}

output "nsg_ids" {
  value = module.network.nsg_ids
}

output "storage_account_id" {
  value = module.storage.storage_account_id
}

output "vm_id" {
  value = module.compute.vm_id
}

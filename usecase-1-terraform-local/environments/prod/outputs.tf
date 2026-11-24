output "vpc_self_link" { value = module.network.network_self_link }
output "subnet_self_link" { value = module.network.subnet_self_link }
output "vm_name" {
  value = try(module.compute[0].instance_name, null)
}
output "bucket_name" {
  value = try(module.storage[0].bucket_name, null)
}

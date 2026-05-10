output "vm_id" {
  description = "ID виртуальной машины"
  value       = module.vm.vm_id
}

output "vm_name" {
  description = "Имя виртуальной машины"
  value       = module.vm.vm_name
}

output "internal_ip" {
  description = "Внутренний IP"
  value       = module.vm.internal_ip
}

output "external_ip" {
  description = "Внешний IP"
  value       = module.vm.external_ip
}

output "data_disk_id" {
  description = "ID подключаемого диска"
  value       = module.vm.data_disk_id
}
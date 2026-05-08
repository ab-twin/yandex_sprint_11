output "vm_id" {
  description = "ID виртуальной машины"
  value       = yandex_compute_instance.vm.id
}

output "vm_name" {
  description = "Имя виртуальной машины"
  value       = yandex_compute_instance.vm.name
}

output "internal_ip" {
  description = "Внутренний IP адрес"
  value       = yandex_compute_instance.vm.network_interface[0].ip_address
}

output "external_ip" {
  description = "Внешний IP адрес"
  value       = try(yandex_compute_instance.vm.network_interface[0].nat_ip_address, null)
}

output "data_disk_id" {
  description = "ID подключаемого диска"
  value       = yandex_compute_disk.data_disk.id
}

output "data_disk_name" {
  description = "Имя подключаемого диска"
  value       = yandex_compute_disk.data_disk.name
}
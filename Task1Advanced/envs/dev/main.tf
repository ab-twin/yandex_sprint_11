module "vm" {
  source = "../../modules/vm"

  vm_name           = var.vm_name
  zone              = var.zone
  cores             = var.cores
  memory_gb         = var.memory_gb
  subnet_id         = var.subnet_id
  ssh_user          = var.ssh_user
  ssh_public_key    = var.ssh_public_key
  image_id          = var.image_id
  boot_disk_size_gb = var.boot_disk_size_gb
  boot_disk_type    = var.boot_disk_type
  data_disk_size_gb = var.data_disk_size_gb
  data_disk_type    = var.data_disk_type
  assign_public_ip  = var.assign_public_ip
}

output "vm_id" {
  value = module.vm.vm_id
}

output "vm_name" {
  value = module.vm.vm_name
}

output "internal_ip" {
  value = module.vm.internal_ip
}

output "external_ip" {
  value = module.vm.external_ip
}

output "data_disk_id" {
  value = module.vm.data_disk_id
}
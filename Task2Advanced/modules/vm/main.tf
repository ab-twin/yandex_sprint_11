terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

resource "yandex_compute_disk" "data_disk" {
  name = "${var.vm_name}-data"
  type = var.data_disk_type
  zone = var.zone
  size = var.data_disk_size_gb
}

resource "yandex_compute_instance" "vm" {
  name        = var.vm_name
  platform_id = var.platform_id
  zone        = var.zone

  resources {
    cores  = var.cores
    memory = var.memory_gb
  }

  boot_disk {
    initialize_params {
      image_id = var.image_id
      size     = var.boot_disk_size_gb
      type     = var.boot_disk_type
    }
  }

  secondary_disk {
    disk_id = yandex_compute_disk.data_disk.id
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = var.assign_public_ip
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${var.ssh_public_key}"
  }
}
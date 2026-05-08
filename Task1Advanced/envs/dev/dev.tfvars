yc_token  = "replace-me"
cloud_id  = "replace-me"
folder_id = "replace-me"

zone    = "ru-central1-a"
vm_name = "future20-dev-vm"

cores     = 2
memory_gb = 4

subnet_id      = "replace-me"
ssh_user       = "ubuntu"
ssh_public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIExampleDevKey user@host"

image_id          = "fd8q1e6i0nq5dn7aht26"
boot_disk_size_gb = 20
boot_disk_type    = "network-hdd"

data_disk_size_gb = 20
data_disk_type    = "network-hdd"

assign_public_ip = true
yc_token  = "replace-me"
cloud_id  = "replace-me"
folder_id = "replace-me"

zone    = "ru-central1-b"
vm_name = "future20-stage-vm"

cores     = 4
memory_gb = 8

subnet_id      = "replace-me"
ssh_user       = "ubuntu"
ssh_public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIExampleStageKey user@host"

image_id          = "fd8q1e6i0nq5dn7aht26"
boot_disk_size_gb = 30
boot_disk_type    = "network-ssd"

data_disk_size_gb = 50
data_disk_type    = "network-ssd"

assign_public_ip = true
variable "yc_token" {
  description = "Yandex Cloud IAM token"
  type        = string
  sensitive   = true
}

variable "cloud_id" {
  description = "Cloud ID"
  type        = string
}

variable "folder_id" {
  description = "Folder ID"
  type        = string
}

variable "zone" {
  description = "Зона доступности"
  type        = string
}

variable "vm_name" {
  description = "Имя ВМ"
  type        = string
}

variable "cores" {
  description = "Количество vCPU"
  type        = number
}

variable "memory_gb" {
  description = "RAM в ГБ"
  type        = number
}

variable "subnet_id" {
  description = "ID подсети"
  type        = string
}

variable "ssh_user" {
  description = "Пользователь для SSH"
  type        = string
}

variable "ssh_public_key" {
  description = "Публичный SSH-ключ"
  type        = string
  sensitive   = true
}

variable "image_id" {
  description = "ID образа"
  type        = string
}

variable "boot_disk_size_gb" {
  description = "Размер boot disk"
  type        = number
}

variable "boot_disk_type" {
  description = "Тип boot disk"
  type        = string
}

variable "data_disk_size_gb" {
  description = "Размер подключаемого диска"
  type        = number
}

variable "data_disk_type" {
  description = "Тип подключаемого диска"
  type        = string
}

variable "assign_public_ip" {
  description = "Нужен ли внешний IP"
  type        = bool
}
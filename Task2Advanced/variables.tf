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
  default     = "ru-central1-a"
}

variable "vm_name" {
  description = "Имя виртуальной машины"
  type        = string
}

variable "platform_id" {
  description = "Платформа ВМ"
  type        = string
  default     = "standard-v3"
}

variable "cores" {
  description = "Количество vCPU"
  type        = number
}

variable "memory_gb" {
  description = "Объём RAM в ГБ"
  type        = number
}

variable "subnet_id" {
  description = "ID подсети"
  type        = string
}

variable "ssh_user" {
  description = "Пользователь для SSH"
  type        = string
  default     = "ubuntu"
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
  description = "Размер boot диска в ГБ"
  type        = number
  default     = 20
}

variable "boot_disk_type" {
  description = "Тип boot диска"
  type        = string
  default     = "network-hdd"
}

variable "data_disk_size_gb" {
  description = "Размер подключаемого диска в ГБ"
  type        = number
}

variable "data_disk_type" {
  description = "Тип подключаемого диска"
  type        = string
  default     = "network-hdd"
}

variable "assign_public_ip" {
  description = "Назначить внешний IP"
  type        = bool
  default     = true
}
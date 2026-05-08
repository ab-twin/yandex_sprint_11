variable "vm_name" {
  description = "Имя виртуальной машины"
  type        = string
}

variable "zone" {
  description = "Зона доступности"
  type        = string
}

variable "platform_id" {
  description = "Тип платформы ВМ"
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
  description = "ID образа для boot disk"
  type        = string
}

variable "boot_disk_size_gb" {
  description = "Размер системного диска в ГБ"
  type        = number
  default     = 20
}

variable "boot_disk_type" {
  description = "Тип системного диска"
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
  description = "Назначать ли внешний IP"
  type        = bool
  default     = true
}
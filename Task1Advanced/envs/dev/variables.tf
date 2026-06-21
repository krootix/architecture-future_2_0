# Переменные окружения разработки

variable "yc_token" {
  description = "OAuth токен для Yandex Cloud"
  type        = string
  sensitive   = true
}

variable "cloud_id" {
  description = "ID облака Yandex Cloud"
  type        = string
}

variable "folder_id" {
  description = "ID папки Yandex Cloud"
  type        = string
}

variable "zone" {
  description = "Зона доступности"
  type        = string
  default     = "ru-central1-a"
}

variable "cpu_cores" {
  description = "Количество ядер CPU"
  type        = number
  default     = 2
}

variable "ram_mb" {
  description = "Объем RAM в МБ"
  type        = number
  default     = 4096
}

variable "core_fraction" {
  description = "Гарантированная доля CPU"
  type        = number
  default     = 50
}

variable "boot_disk_size" {
  description = "Размер загрузочного диска в ГБ"
  type        = number
  default     = 30
}

variable "additional_disk_size" {
  description = "Размер дополнительного диска в ГБ"
  type        = number
  default     = 20
}

variable "ssh_user" {
  description = "Имя пользователя для SSH"
  type        = string
  default     = "ubuntu"
}

variable "ssh_public_key_path" {
  description = "Путь к публичному SSH ключу"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "ssh_private_key_path" {
  description = "Путь к приватному SSH ключу"
  type        = string
  default     = "~/.ssh/id_rsa"
}

variable "tags" {
  description = "Теги для ресурсов"
  type        = map(string)
  default = {
    Environment = "dev"
    Project     = "Future2.0"
    ManagedBy   = "Terraform"
    CostCenter  = "R&D"
  }
}
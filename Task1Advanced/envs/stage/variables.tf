# Переменные окружения стейджинга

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
  default     = 4
}

variable "ram_mb" {
  description = "Объем RAM в МБ"
  type        = number
  default     = 8192
}

variable "core_fraction" {
  description = "Гарантированная доля CPU"
  type        = number
  default     = 100
}

variable "boot_disk_size" {
  description = "Размер загрузочного диска в ГБ"
  type        = number
  default     = 50
}

variable "additional_disk_size" {
  description = "Размер дополнительного диска в ГБ"
  type        = number
  default     = 50
}

variable "secondary_disks" {
  description = "Дополнительные диски для подключения"
  type = list(object({
    disk_id     = string
    auto_delete = bool
    device_name = string
    mode        = string
  }))
  default = []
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

variable "allowed_ssh_cidrs" {
  description = "CIDR блоки для SSH доступа"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "tags" {
  description = "Теги для ресурсов"
  type        = map(string)
  default = {
    Environment = "stage"
    Project     = "Future2.0"
    ManagedBy   = "Terraform"
    CostCenter  = "QA"
  }
}
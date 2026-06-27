# Переменные модуля ВМ для Yandex Cloud

variable "environment" {
  description = "Имя окружения (dev, stage, prod)"
  type        = string
  validation {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "Окружение должно быть одним из: dev, stage, prod."
  }
}

variable "vm_name" {
  description = "Имя виртуальной машины"
  type        = string
  default     = ""
}

variable "description" {
  description = "Описание ВМ"
  type        = string
  default     = ""
}

variable "hostname" {
  description = "Имя хоста ВМ"
  type        = string
  default     = ""
}

variable "zone" {
  description = "Зона доступности Yandex Cloud (ru-central1-a, ru-central1-b, ru-central1-c)"
  type        = string
  default     = "ru-central1-a"
}

variable "platform_id" {
  description = "Платформа ВМ (standard-v1, standard-v2, standard-v3)"
  type        = string
  default     = "standard-v3"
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
  description = "Гарантированная доля CPU (5, 20, 50, 100)"
  type        = number
  default     = 100
}

variable "gpus" {
  description = "Количество GPU (0 если не требуется)"
  type        = number
  default     = 0
}

variable "image_family" {
  description = "Семейство образа (ubuntu-2204-lts, ubuntu-2004-lts, centos-7, etc.)"
  type        = string
  default     = "ubuntu-2204-lts"
}

variable "image_id" {
  description = "ID образа (если указан, используется вместо image_family)"
  type        = string
  default     = ""
}

variable "boot_disk_size" {
  description = "Размер загрузочного диска в ГБ"
  type        = number
  default     = 20
}

variable "boot_disk_type" {
  description = "Тип загрузочного диска (network-hdd, network-ssd, network-ssd-nonreplicated)"
  type        = string
  default     = "network-ssd"
}

variable "existing_subnet_id" {
  description = "ID существующей подсети (если не создаем новую)"
  type        = string
  default     = ""
}

variable "create_network" {
  description = "Создавать новую сеть и подсеть"
  type        = bool
  default     = false
}

variable "subnet_cidr" {
  description = "CIDR блок для новой подсети"
  type        = list(string)
  default     = ["192.168.10.0/24"]
}

variable "ip_address" {
  description = "Внутренний IP адрес (если требуется статический)"
  type        = string
  default     = ""
}

variable "enable_nat" {
  description = "Включить NAT для публичного доступа"
  type        = bool
  default     = true
}

variable "static_nat_ip" {
  description = "Статический публичный IP адрес"
  type        = string
  default     = ""
}

variable "create_static_ip" {
  description = "Создать статический публичный IP"
  type        = bool
  default     = false
}

variable "security_group_ids" {
  description = "Список ID групп безопасности"
  type        = list(string)
  default     = []
}

variable "ssh_user" {
  description = "Имя пользователя для SSH"
  type        = string
  default     = "ubuntu"
}

variable "ssh_public_key" {
  description = "Публичный SSH ключ"
  type        = string
  default     = ""
}

variable "metadata" {
  description = "Дополнительные метаданные для ВМ"
  type        = map(string)
  default     = {}
}

variable "maintenance_policy" {
  description = "Политика обслуживания (unspecified, migrate, restart)"
  type        = string
  default     = "unspecified"
}

variable "maintenance_grace_period" {
  description = "Период ожидания перед обслуживанием (например, 60s)"
  type        = string
  default     = ""
}

variable "network_acceleration_type" {
  description = "Тип ускорения сети (standard, software_accelerated)"
  type        = string
  default     = "standard"
}

variable "allow_stopping_for_update" {
  description = "Разрешить остановку ВМ для обновления"
  type        = bool
  default     = true
}

variable "additional_disk_size" {
  description = "Размер дополнительного диска в ГБ (0 - пропустить)"
  type        = number
  default     = 0
}

variable "additional_disk_type" {
  description = "Тип дополнительного диска"
  type        = string
  default     = "network-hdd"
}

variable "additional_disk_device" {
  description = "Имя устройства для дополнительного диска"
  type        = string
  default     = "vdb"
}

variable "additional_disk_auto_delete" {
  description = "Удалять дополнительный диск при удалении ВМ"
  type        = bool
  default     = true
}

variable "secondary_disks" {
  description = "Список дополнительных дисков для подключения"
  type = list(object({
    disk_id     = string
    auto_delete = bool
    device_name = string
    mode        = string
  }))
  default = []
}

variable "tags" {
  description = "Дополнительные теги для всех ресурсов"
  type        = map(string)
  default     = {}
}
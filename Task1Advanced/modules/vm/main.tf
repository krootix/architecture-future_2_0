# Модуль виртуальной машины для Yandex Cloud
# Этот модуль создает ВМ с настраиваемыми параметрами в Yandex Cloud

locals {
  vm_name = var.vm_name != "" ? var.vm_name : "${var.environment}-vm-${random_id.vm_id.hex}"
}

resource "random_id" "vm_id" {
  byte_length = 4
}

# Data source для получения образа
data "yandex_compute_image" "vm_image" {
  family = var.image_family != "" ? var.image_family : "ubuntu-2204-lts"
}

# Data source для получения существующей подсети (если не создаем новую)
data "yandex_vpc_subnet" "existing" {
  count = var.existing_subnet_id != "" ? 1 : 0
  id    = var.existing_subnet_id
}

# Создание сети (если не используется существующая)
resource "yandex_vpc_network" "network" {
  count = var.create_network && var.existing_subnet_id == "" ? 1 : 0
  name  = "${local.vm_name}-network"
  labels = merge(var.tags, {
    Environment = var.environment
  })
}

# Создание подсети (если не используется существующая)
resource "yandex_vpc_subnet" "subnet" {
  count          = var.create_network && var.existing_subnet_id == "" ? 1 : 0
  name           = "${local.vm_name}-subnet"
  zone           = var.zone
  v4_cidr_blocks = var.subnet_cidr
  network_id     = yandex_vpc_network.network[0].id
  labels = merge(var.tags, {
    Environment = var.environment
  })
}

# Получение ID подсети (существующей или созданной)
locals {
  subnet_id = var.existing_subnet_id != "" ? var.existing_subnet_id : yandex_vpc_subnet.subnet[0].id
}

# Создание диска (если не используется существующий)
resource "yandex_compute_disk" "boot_disk" {
  name     = "${local.vm_name}-boot-disk"
  type     = var.boot_disk_type
  zone     = var.zone
  size     = var.boot_disk_size
  image_id = var.image_id != "" ? var.image_id : data.yandex_compute_image.vm_image.id
  labels = merge(var.tags, {
    Environment = var.environment
    DiskType    = "boot"
  })
}

# Основной ресурс ВМ
resource "yandex_compute_instance" "main_vm" {
  name        = local.vm_name
  description = var.description
  hostname    = var.hostname != "" ? var.hostname : local.vm_name
  zone        = var.zone
  platform_id = var.platform_id

  resources {
    cores         = var.cpu_cores
    memory        = var.ram_mb
    core_fraction = var.core_fraction
    gpus          = var.gpus
  }

  boot_disk {
    disk_id = yandex_compute_disk.boot_disk.id
  }

  # Дополнительные диски
  dynamic "secondary_disk" {
    for_each = var.secondary_disks
    content {
      disk_id     = secondary_disk.value.disk_id
      auto_delete = secondary_disk.value.auto_delete
      device_name = secondary_disk.value.device_name
      mode        = secondary_disk.value.mode
    }
  }

  network_interface {
    subnet_id          = local.subnet_id
    ip_address         = var.ip_address != "" ? var.ip_address : null
    nat                = var.enable_nat
    nat_ip_address     = var.static_nat_ip != "" ? var.static_nat_ip : null
    security_group_ids = var.security_group_ids
  }

  metadata = var.metadata != {} ? var.metadata : {
    ssh-keys = var.ssh_public_key != "" ? "${var.ssh_user}:${var.ssh_public_key}" : ""
  }

  # Настройка обслуживания
  maintenance_policy     = var.maintenance_policy
  maintenance_grace_period = var.maintenance_grace_period

  # Настройка ускорения сети
  network_acceleration_type = var.network_acceleration_type

  # Разрешить остановку для обновления
  allow_stopping_for_update = var.allow_stopping_for_update

  labels = merge(var.tags, {
    Name        = local.vm_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    Module      = "vm_module"
  })
}

# Создание дополнительного EBS диска
resource "yandex_compute_disk" "additional_disk" {
  count = var.additional_disk_size > 0 ? 1 : 0

  name        = "${local.vm_name}-additional-disk"
  type        = var.additional_disk_type
  zone        = var.zone
  size        = var.additional_disk_size
  description = "Additional disk for ${local.vm_name}"

  labels = merge(var.tags, {
    Environment = var.environment
    DiskType    = "additional"
  })
}

# Подключение дополнительного диска к ВМ
resource "yandex_compute_instance_disk" "additional_disk_att" {
  count = var.additional_disk_size > 0 ? 1 : 0

  instance_id = yandex_compute_instance.main_vm.id
  disk_id     = yandex_compute_disk.additional_disk[0].id
  device_name = var.additional_disk_device
  auto_delete = var.additional_disk_auto_delete
  mode        = "READ_WRITE"
}

# Создание статического публичного IP (если требуется)
resource "yandex_vpc_address" "static_ip" {
  count = var.create_static_ip ? 1 : 0

  name = "${local.vm_name}-static-ip"

  external_ipv4_address {
    zone_id = var.zone
  }

  labels = merge(var.tags, {
    Environment = var.environment
  })
}
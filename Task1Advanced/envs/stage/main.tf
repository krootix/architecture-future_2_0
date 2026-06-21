# Конфигурация окружения стейджинга в Yandex Cloud

terraform {
  required_version = ">= 1.0"

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.47.0"
    }
  }

  backend "s3" {
    bucket         = "terraform-state-stage"
    key            = "stage/terraform.tfstate"
    region         = "ru-central1"
    endpoint       = "storage.yandexcloud.net"
    access_key     = ""
    secret_key     = ""
    skip_region_validation = true
    skip_credentials_validation = true
  }
}

provider "yandex" {
  token     = var.yc_token
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone      = var.zone
}

# Создание сети и подсети для stage
resource "yandex_vpc_network" "stage_network" {
  name = "stage-network"
}

resource "yandex_vpc_subnet" "stage_subnet" {
  name           = "stage-subnet"
  zone           = var.zone
  v4_cidr_blocks = ["192.168.20.0/24"]
  network_id     = yandex_vpc_network.stage_network.id
}

# Группа безопасности для stage
resource "yandex_vpc_security_group" "stage_sg" {
  name        = "stage-security-group"
  description = "Security group for staging environment"
  network_id  = yandex_vpc_network.stage_network.id

  ingress {
    protocol       = "TCP"
    description    = "SSH"
    v4_cidr_blocks = var.allowed_ssh_cidrs
    port           = 22
  }

  ingress {
    protocol       = "TCP"
    description    = "HTTP"
    v4_cidr_blocks = ["0.0.0.0/0"]
    port           = 80
  }

  ingress {
    protocol       = "TCP"
    description    = "HTTPS"
    v4_cidr_blocks = ["0.0.0.0/0"]
    port           = 443
  }

  ingress {
    protocol       = "TCP"
    description    = "Monitoring"
    v4_cidr_blocks = ["0.0.0.0/0"]
    port           = 9100
  }

  egress {
    protocol       = "ANY"
    description    = "All outbound"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

# Скрипт user data для stage
locals {
  user_data_stage = <<-EOF
    #cloud-config
    users:
      - name: ${var.ssh_user}
        sudo: ALL=(ALL) NOPASSWD:ALL
        shell: /bin/bash
        ssh-authorized-keys:
          - ${file(var.ssh_public_key_path)}
    packages:
      - docker.io
      - docker-compose
      - git
      - curl
      - wget
      - vim
      - prometheus-node-exporter
      - python3-pip
      - postgresql-client
    runcmd:
      - systemctl enable docker
      - systemctl start docker
      - usermod -aG docker ${var.ssh_user}
      - systemctl enable prometheus-node-exporter
      - systemctl start prometheus-node-exporter
      - echo "Staging environment ready" > /var/log/stage-setup.log
  EOF
}

# Вызов модуля ВМ
module "stage_vm" {
  source = "../../modules/vm"

  environment     = "stage"
  vm_name         = "stage-vm"
  description     = "Staging virtual machine"
  zone            = var.zone
  cpu_cores       = var.cpu_cores
  ram_mb          = var.ram_mb
  core_fraction   = var.core_fraction

  existing_subnet_id = yandex_vpc_subnet.stage_subnet.id
  enable_nat         = true

  security_group_ids = [yandex_vpc_security_group.stage_sg.id]

  boot_disk_size = var.boot_disk_size
  boot_disk_type = "network-ssd"

  additional_disk_size = var.additional_disk_size
  additional_disk_type = "network-ssd"

  secondary_disks = var.secondary_disks

  ssh_user        = var.ssh_user
  ssh_public_key  = file(var.ssh_public_key_path)

  metadata = {
    user-data = local.user_data_stage
    enable-oslogin = "false"
  }

  allow_stopping_for_update = true

  tags = var.tags
}

# Выходные данные
output "stage_vm_details" {
  value = {
    vm_id       = module.stage_vm.vm_id
    vm_name     = module.stage_vm.vm_name
    private_ip  = module.stage_vm.vm_private_ip
    public_ip   = module.stage_vm.vm_public_ip
    cpu         = module.stage_vm.vm_cpu_cores
    ram_mb      = module.stage_vm.vm_ram_mb
    ssh_command = module.stage_vm.ssh_command
  }
}
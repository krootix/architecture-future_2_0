# Конфигурация окружения разработки в Yandex Cloud

terraform {
  required_version = ">= 1.0"

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.47.0"
    }
  }

  backend "s3" {
    # Используем Object Storage для хранения состояния
    bucket         = "terraform-state-dev"
    key            = "dev/terraform.tfstate"
    region         = "ru-central1"
    endpoint       = "storage.yandexcloud.net"
    access_key     = "" # Заполняется через переменные
    secret_key     = "" # Заполняется через переменные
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

# Создание сети и подсети для dev
resource "yandex_vpc_network" "dev_network" {
  name = "dev-network"
}

resource "yandex_vpc_subnet" "dev_subnet" {
  name           = "dev-subnet"
  zone           = var.zone
  v4_cidr_blocks = ["192.168.10.0/24"]
  network_id     = yandex_vpc_network.dev_network.id
}

# Группа безопасности для dev
resource "yandex_vpc_security_group" "dev_sg" {
  name        = "dev-security-group"
  description = "Security group for development environment"
  network_id  = yandex_vpc_network.dev_network.id

  ingress {
    protocol       = "TCP"
    description    = "SSH"
    v4_cidr_blocks = ["0.0.0.0/0"]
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

  egress {
    protocol       = "ANY"
    description    = "All outbound"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

# Скрипт user data для dev
locals {
  user_data_dev = <<-EOF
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
    runcmd:
      - systemctl enable docker
      - systemctl start docker
      - usermod -aG docker ${var.ssh_user}
      - echo "Development environment ready" > /var/log/dev-setup.log
  EOF
}

# Вызов модуля ВМ
module "dev_vm" {
  source = "../../modules/vm"

  environment     = "dev"
  vm_name         = "dev-vm"
  description     = "Development virtual machine"
  zone            = var.zone
  cpu_cores       = var.cpu_cores
  ram_mb          = var.ram_mb
  core_fraction   = var.core_fraction

  existing_subnet_id = yandex_vpc_subnet.dev_subnet.id
  enable_nat         = true

  security_group_ids = [yandex_vpc_security_group.dev_sg.id]

  boot_disk_size = var.boot_disk_size
  boot_disk_type = "network-ssd"

  additional_disk_size = var.additional_disk_size
  additional_disk_type = "network-hdd"

  ssh_user        = var.ssh_user
  ssh_public_key  = file(var.ssh_public_key_path)

  metadata = {
    user-data = local.user_data_dev
    enable-oslogin = "false"
  }

  allow_stopping_for_update = true

  tags = var.tags
}

# Выходные данные
output "dev_vm_details" {
  value = {
    vm_id       = module.dev_vm.vm_id
    vm_name     = module.dev_vm.vm_name
    private_ip  = module.dev_vm.vm_private_ip
    public_ip   = module.dev_vm.vm_public_ip
    cpu         = module.dev_vm.vm_cpu_cores
    ram_mb      = module.dev_vm.vm_ram_mb
    ssh_command = module.dev_vm.ssh_command
  }
}

output "dev_vm_connection" {
  value = "ssh -i ${var.ssh_private_key_path} ${var.ssh_user}@${module.dev_vm.vm_public_ip}"
  sensitive = true
}
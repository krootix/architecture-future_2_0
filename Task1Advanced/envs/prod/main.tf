# Конфигурация производственного окружения в Yandex Cloud

terraform {
  required_version = ">= 1.0"

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.47.0"
    }
  }

  backend "s3" {
    bucket         = "terraform-state-prod"
    key            = "prod/terraform.tfstate"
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

# Создание сети и подсети для prod
resource "yandex_vpc_network" "prod_network" {
  name = "prod-network"
}

resource "yandex_vpc_subnet" "prod_subnet" {
  name           = "prod-subnet"
  zone           = var.zone
  v4_cidr_blocks = ["192.168.30.0/24"]
  network_id     = yandex_vpc_network.prod_network.id
}

# Группа безопасности для prod
resource "yandex_vpc_security_group" "prod_sg" {
  name        = "prod-security-group"
  description = "Security group for production environment"
  network_id  = yandex_vpc_network.prod_network.id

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
    v4_cidr_blocks = var.monitoring_cidrs
    port           = 9100
  }

  egress {
    protocol       = "ANY"
    description    = "All outbound"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

# Скрипт user data для prod
locals {
  user_data_prod = <<-EOF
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
      - fail2ban
      - prometheus-node-exporter
      - postgresql-client
      - redis-tools
      - python3-pip
    runcmd:
      - systemctl enable docker
      - systemctl start docker
      - usermod -aG docker ${var.ssh_user}
      - systemctl enable prometheus-node-exporter
      - systemctl start prometheus-node-exporter
      - systemctl enable fail2ban
      - systemctl start fail2ban
      # Настройка параметров системы
      - sysctl -w vm.swappiness=10
      - sysctl -w vm.vfs_cache_pressure=50
      - echo "vm.swappiness=10" >> /etc/sysctl.conf
      - echo "vm.vfs_cache_pressure=50" >> /etc/sysctl.conf
      # Создание приложений
      - mkdir -p /opt/app /var/log/app /var/lib/app
      - chown -R ${var.ssh_user}:${var.ssh_user} /opt/app /var/log/app /var/lib/app
      - echo "Production environment ready" > /var/log/prod-setup.log
  EOF
}

# Вызов модуля ВМ
module "prod_vm" {
  source = "../../modules/vm"

  environment     = "prod"
  vm_name         = "prod-vm"
  description     = "Production virtual machine"
  zone            = var.zone
  cpu_cores       = var.cpu_cores
  ram_mb          = var.ram_mb
  core_fraction   = var.core_fraction
  platform_id     = var.platform_id

  existing_subnet_id = yandex_vpc_subnet.prod_subnet.id
  enable_nat         = true
  create_static_ip   = true

  security_group_ids = [yandex_vpc_security_group.prod_sg.id]

  boot_disk_size = var.boot_disk_size
  boot_disk_type = "network-ssd"

  additional_disk_size = var.additional_disk_size
  additional_disk_type = "network-ssd"

  secondary_disks = var.secondary_disks

  ssh_user        = var.ssh_user
  ssh_public_key  = file(var.ssh_public_key_path)

  metadata = {
    user-data = local.user_data_prod
    enable-oslogin = "false"
  }

  allow_stopping_for_update = false  # В продакшене не останавливаем

  tags = var.tags
}

# Выходные данные
output "prod_vm_details" {
  value = {
    vm_id       = module.prod_vm.vm_id
    vm_name     = module.prod_vm.vm_name
    private_ip  = module.prod_vm.vm_private_ip
    public_ip   = module.prod_vm.vm_public_ip
    static_ip   = module.prod_vm.static_ip_address
    cpu         = module.prod_vm.vm_cpu_cores
    ram_mb      = module.prod_vm.vm_ram_mb
    ssh_command = module.prod_vm.ssh_command
  }
  sensitive = true
}

output "prod_vm_connection" {
  value = "ssh -i ${var.ssh_private_key_path} ${var.ssh_user}@${module.prod_vm.vm_public_ip}"
  sensitive = true
}
# Выходные данные модуля ВМ для Yandex Cloud

output "vm_id" {
  description = "ID созданной виртуальной машины"
  value       = yandex_compute_instance.main_vm.id
}

output "vm_name" {
  description = "Имя созданной виртуальной машины"
  value       = yandex_compute_instance.main_vm.name
}

output "vm_private_ip" {
  description = "Внутренний IP адрес ВМ"
  value       = yandex_compute_instance.main_vm.network_interface.0.ip_address
}

output "vm_public_ip" {
  description = "Публичный IP адрес ВМ"
  value       = yandex_compute_instance.main_vm.network_interface.0.nat_ip_address
}

output "vm_zone" {
  description = "Зона доступности ВМ"
  value       = yandex_compute_instance.main_vm.zone
}

output "vm_cpu_cores" {
  description = "Количество ядер CPU"
  value       = yandex_compute_instance.main_vm.resources.0.cores
}

output "vm_ram_mb" {
  description = "Объем RAM в МБ"
  value       = yandex_compute_instance.main_vm.resources.0.memory
}

output "boot_disk_id" {
  description = "ID загрузочного диска"
  value       = yandex_compute_disk.boot_disk.id
}

output "additional_disk_id" {
  description = "ID дополнительного диска (если создан)"
  value       = var.additional_disk_size > 0 ? yandex_compute_disk.additional_disk[0].id : null
}

output "additional_disk_device" {
  description = "Имя устройства дополнительного диска"
  value       = var.additional_disk_size > 0 ? yandex_compute_instance_disk.additional_disk_att[0].device_name : null
}

output "static_ip_address" {
  description = "Статический публичный IP адрес (если создан)"
  value       = var.create_static_ip ? yandex_vpc_address.static_ip[0].external_ipv4_address[0].address : null
}

output "ssh_command" {
  description = "Команда для SSH доступа к ВМ"
  value       = "ssh -i ${var.ssh_user}@${yandex_compute_instance.main_vm.network_interface.0.nat_ip_address}"
}

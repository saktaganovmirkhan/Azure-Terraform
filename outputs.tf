output "resource_group_name" {
  description = "Группа ресурсов, созданная для этой лаборатории."
  value       = azurerm_resource_group.rg.name
}

output "vnet_name" {
  description = "Виртуальная сеть, созданная для этой лаборатории."
  value       = azurerm_virtual_network.vnet.name
}

output "public_ip_address" {
  description = "Публичный IPv4-адрес, назначенный виртуальной машине Linux."
  value       = azurerm_public_ip.pip.ip_address
}

output "ssh_command" {
  description = "Команда SSH для подключения с использованием ключа по умолчанию."
  value       = "ssh ${var.admin_username}@${azurerm_public_ip.pip.ip_address}"
}
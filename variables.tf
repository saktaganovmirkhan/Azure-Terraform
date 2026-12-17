variable "location" {
  description = "Регион Azure, в котором нужно создать ресурсы для лаборатории."
  type        = string
  default     = "swedencentral"
}

variable "name_prefix" {
  description = "Короткий префикс в нижнем регистре, используемый для именования ресурсов лаборатории."
  type        = string
  default     = "tfazlab"

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{1,10}[a-z0-9]$", var.name_prefix))
    error_message = "name_prefix must be 3–12 characters. Use lowercase letters, numbers, and hyphens."
  }
}

variable "vm_size" {
  description = "Размер виртуальной машины Azure."
  type        = string
  default     = "Standard_B2s_v2"
}

variable "admin_username" {
  description = "Имя пользователя-администратора Linux для доступа по SSH."
  type        = string
  default     = "azureuser"
}

variable "admin_source_cidr" {
  description = "Ваш текущий публичный IPv4-адрес в нотации CIDR (например, 203.0.113.10/32)."
  type        = string

  validation {
    condition = (
      can(regex("^[0-9]{1,3}(\\.[0-9]{1,3}){3}/32$", var.admin_source_cidr))
    )
    error_message = "admin_source_cidr must be a valid IPv4 address followed by /32."
  }
}

variable "ssh_public_key" {
  description = "Полное содержимое вашего файла публичного ключа SSH. Никогда не указывайте здесь приватный ключ."
  type        = string

  validation {
    condition = (
      startswith(var.ssh_public_key, "ssh-ed25519 ") ||
      startswith(var.ssh_public_key, "ssh-rsa ")
    )
    error_message = "ssh_public_key must be an OpenSSH Ed25519 or RSA public key."
  }
}

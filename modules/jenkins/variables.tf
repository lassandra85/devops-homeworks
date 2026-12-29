variable "namespace" {
  description = "Namespace в Kubernetes для Jenkins"
  type        = string
  default     = "jenkins"
}

variable "chart_version" {
  description = "Версія Helm-чарту Jenkins"
  type        = string
  default     = "5.1.15"
}

variable "admin_user" {
  description = "Логін адміністратора Jenkins"
  type        = string
  default     = "admin"
}

variable "admin_password" {
  description = "Пароль адміністратора Jenkins"
  type        = string
  sensitive   = true
  default     = "Admin12345!"
}

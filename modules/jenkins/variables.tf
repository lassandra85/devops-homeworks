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
  description = "Пароль адміністратора Jenkins (передається через TF_VAR_admin_password)"
  type        = string
  sensitive   = true
}

variable "kaniko_role_arn" {
  description = "ARN IAM-ролі для агента Kaniko (IRSA)"
  type        = string
}

variable "github_repo_url" {
  description = "URL репозиторію GitHub для створення Pipeline Job через JCasC"
  type        = string
}

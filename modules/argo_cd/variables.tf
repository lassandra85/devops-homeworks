variable "namespace" {
  description = "Namespace в Kubernetes для Argo CD"
  type        = string
  default     = "argocd"
}

variable "chart_version" {
  description = "Версія Helm-чарту Argo CD"
  type        = string
  default     = "6.7.11"
}

variable "repo_url" {
  description = "URL GitHub репозиторію з Helm-чартом застосунку"
  type        = string
}

variable "target_revision" {
  description = "Гілка Git, за якою стежить Argo CD"
  type        = string
  default     = "lesson-8-9"
}

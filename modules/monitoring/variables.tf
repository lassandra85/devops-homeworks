variable "namespace" {
  description = "Namespace в Kubernetes для Prometheus та Grafana"
  type        = string
  default     = "monitoring"
}

variable "chart_version" {
  description = "Версія Helm-чарту kube-prometheus-stack"
  type        = string
  default     = "58.2.2"
}

variable "grafana_admin_password" {
  description = "Пароль адміністратора Grafana (передається через TF_VAR_grafana_admin_password)"
  type        = string
  sensitive   = true
}

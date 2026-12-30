output "monitoring_namespace" {
  description = "Namespace моніторингу"
  value       = kubernetes_namespace.monitoring.metadata[0].name
}

output "grafana_port_forward_command" {
  description = "Команда для доступу до Grafana"
  value       = "kubectl port-forward svc/grafana 3000:80 -n ${var.namespace}"
}

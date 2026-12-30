output "jenkins_namespace" {
  description = "Namespace Jenkins"
  value       = kubernetes_namespace.jenkins.metadata[0].name
}

output "jenkins_port_forward_command" {
  description = "Команда для доступу до Jenkins через port-forward"
  value       = "kubectl port-forward svc/jenkins 8080:8080 -n ${var.namespace}"
}

output "jenkins_admin_user" {
  description = "Логін адміністратора Jenkins"
  value       = var.admin_user
}

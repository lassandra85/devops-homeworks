data "kubernetes_service" "jenkins" {
  metadata {
    name      = "jenkins"
    namespace = var.namespace
  }

  depends_on = [helm_release.jenkins]
}

output "jenkins_url" {
  description = "Зовнішня адреса LoadBalancer для входу в Jenkins"
  value       = "http://${try(data.kubernetes_service.jenkins.status[0].load_balancer[0].ingress[0].hostname, "pending")}:8080"
}

output "jenkins_admin_user" {
  description = "Логін адміністратора Jenkins"
  value       = var.admin_user
}

output "jenkins_admin_password" {
  description = "Пароль адміністратора Jenkins"
  value       = var.admin_password
  sensitive   = true
}

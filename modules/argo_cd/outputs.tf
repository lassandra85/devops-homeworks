data "kubernetes_service" "argocd_server" {
  metadata {
    name      = "argocd-server"
    namespace = var.namespace
  }

  depends_on = [helm_release.argocd]
}

output "argocd_url" {
  description = "Зовнішня адреса LoadBalancer для входу в Argo CD"
  value       = "http://${try(data.kubernetes_service.argocd_server.status[0].load_balancer[0].ingress[0].hostname, "pending")}"
}

output "argocd_initial_password_command" {
  description = "Команда для отримання початкового пароля адміністратора Argo CD"
  value       = "kubectl -n ${var.namespace} get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d; echo"
}

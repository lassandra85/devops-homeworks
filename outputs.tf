output "ecr_repository_url" {
  description = "URL створеного ECR репозиторію"
  value       = module.ecr.ecr_repository_url
}

output "eks_cluster_name" {
  description = "Ім'я кластера Kubernetes"
  value       = module.eks.cluster_name
}

output "db_endpoint" {
  description = "Endpoint бази даних RDS або Aurora"
  value       = module.rds.db_endpoint
}

output "db_port" {
  description = "Порт бази даних"
  value       = module.rds.db_port
}

output "db_name" {
  description = "Назва бази даних"
  value       = module.rds.db_name
}

output "jenkins_port_forward_command" {
  description = "Команда для доступу до Jenkins"
  value       = module.jenkins.jenkins_port_forward_command
}

output "argocd_url" {
  description = "Зовнішній URL Argo CD"
  value       = module.argo_cd.argocd_url
}

output "argocd_initial_password_command" {
  description = "Команда отримання початкового пароля Argo CD"
  value       = module.argo_cd.argocd_initial_password_command
}

output "grafana_port_forward_command" {
  description = "Команда для доступу до Grafana"
  value       = module.monitoring.grafana_port_forward_command
}

output "ecr_repository_url" {
  description = "URL створеного ECR репозиторію"
  value       = module.ecr.ecr_repository_url
}

output "eks_cluster_name" {
  description = "Ім'я кластера Kubernetes"
  value       = module.eks.cluster_name
}

output "jenkins_url" {
  description = "URL веб-інтерфейсу Jenkins"
  value       = module.jenkins.jenkins_url
}

output "jenkins_admin_user" {
  description = "Логін адміністратора Jenkins"
  value       = module.jenkins.jenkins_admin_user
}

output "argocd_url" {
  description = "URL веб-інтерфейсу Argo CD"
  value       = module.argo_cd.argocd_url
}

output "argocd_initial_password_command" {
  description = "Команда отримання пароля Argo CD"
  value       = module.argo_cd.argocd_initial_password_command
}

output "db_endpoint" {
  description = "Адреса підключення до бази даних RDS або Aurora"
  value       = module.rds.db_endpoint
}

output "db_port" {
  description = "Порт бази даних"
  value       = module.rds.db_port
}

output "db_security_group_id" {
  description = "ID Security Group для БД"
  value       = module.rds.db_security_group_id
}

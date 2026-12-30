output "cluster_name" {
  description = "Ім'я кластера EKS"
  value       = aws_eks_cluster.main.name
}

output "cluster_endpoint" {
  description = "Endpoint для підключення kubectl"
  value       = aws_eks_cluster.main.endpoint
}

output "cluster_ca_certificate" {
  description = "Кореневий сертифікат кластера EKS"
  value       = aws_eks_cluster.main.certificate_authority[0].data
}

output "kaniko_role_arn" {
  description = "ARN IAM-ролі для Kaniko (IRSA)"
  value       = aws_iam_role.kaniko_ecr.arn
}

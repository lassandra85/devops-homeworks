output "cluster_name" {
  description = "Ім'я кластера EKS"
  value       = aws_eks_cluster.main.name
}

output "cluster_endpoint" {
  description = "Endpoint для підключення kubectl"
  value       = aws_eks_cluster.main.endpoint
}

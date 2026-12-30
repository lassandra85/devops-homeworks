output "db_endpoint" {
  description = "Адреса підключення (endpoint) до бази даних або Aurora Cluster"
  value       = var.use_aurora ? try(aws_rds_cluster.this[0].endpoint, null) : try(aws_db_instance.this[0].address, null)
}

output "db_port" {
  description = "Порт підключення до бази даних"
  value       = local.db_port
}

output "db_security_group_id" {
  description = "ID створеної Security Group бази даних"
  value       = aws_security_group.this.id
}

output "db_subnet_group_name" {
  description = "Назва створеної DB Subnet Group"
  value       = aws_db_subnet_group.this.name
}

output "db_name" {
  description = "Назва створеної бази даних"
  value       = var.db_name
}

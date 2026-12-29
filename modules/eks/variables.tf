variable "cluster_name" {
  description = "Назва кластера EKS"
  type        = string
}

variable "vpc_id" {
  description = "ID існуючої VPC"
  type        = string
}

variable "subnet_ids" {
  description = "Список ID підмереж для кластера та нод"
  type        = list(string)
}

variable "instance_type" {
  description = "Тип інстансу EC2 для робочих нод"
  type        = string
  default     = "t3.medium"
}

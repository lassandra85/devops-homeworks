locals {
  db_port = can(regex("mysql", var.engine)) ? 3306 : 5432
}

# Група підмереж для бази даних
resource "aws_db_subnet_group" "this" {
  name       = "${var.name}-subnet-group"
  subnet_ids = var.subnet_ids

  tags = {
    Name = "${var.name}-subnet-group"
  }
}

# Security Group для контролю мережевого доступу до БД
resource "aws_security_group" "this" {
  name        = "${var.name}-sg"
  description = "Allow database traffic inside VPC"
  vpc_id      = var.vpc_id

  ingress {
    description = "Database port access"
    from_port   = local.db_port
    to_port     = local.db_port
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidr_blocks
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.name}-sg"
  }
}

# Parameter Group для звичайної RDS (коли use_aurora = false)
resource "aws_db_parameter_group" "rds" {
  count  = var.use_aurora ? 0 : 1
  name   = "${var.name}-rds-pg"
  family = var.parameter_group_family

  parameter {
    name         = "max_connections"
    apply_method = "pending-reboot"
    value        = var.max_connections
  }

  parameter {
    name  = "log_statement"
    value = var.log_statement
  }

  parameter {
    name  = "work_mem"
    value = var.work_mem
  }
}

# Cluster Parameter Group для Aurora (коли use_aurora = true)
resource "aws_rds_cluster_parameter_group" "aurora" {
  count  = var.use_aurora ? 1 : 0
  name   = "${var.name}-aurora-pg"
  family = var.parameter_group_family

  parameter {
    name         = "max_connections"
    apply_method = "pending-reboot"
    value        = var.max_connections
  }

  parameter {
    name  = "log_statement"
    value = var.log_statement
  }

  parameter {
    name  = "work_mem"
    value = var.work_mem
  }
}

terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.25"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.12"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
  }
}

provider "aws" {
  region = "us-west-2"
}

variable "db_password" {
  description = "Пароль БД (передається через TF_VAR_db_password)"
  type        = string
  sensitive   = true
}

variable "jenkins_admin_password" {
  description = "Пароль Jenkins (передається через TF_VAR_jenkins_admin_password)"
  type        = string
  sensitive   = true
}

variable "grafana_admin_password" {
  description = "Пароль Grafana (передається через TF_VAR_grafana_admin_password)"
  type        = string
  sensitive   = true
}

data "aws_eks_cluster_auth" "main" {
  name = module.eks.cluster_name
}

provider "kubernetes" {
  host                   = module.eks.cluster_endpoint
  cluster_ca_certificate = base64decode(module.eks.cluster_ca_certificate)
  token                  = data.aws_eks_cluster_auth.main.token
}

provider "helm" {
  kubernetes {
    host                   = module.eks.cluster_endpoint
    cluster_ca_certificate = base64decode(module.eks.cluster_ca_certificate)
    token                  = data.aws_eks_cluster_auth.main.token
  }
}

module "s3_backend" {
  source      = "./modules/s3-backend"
  bucket_name = "lassandra85-terraform-state-2026"
  table_name  = "terraform-locks"
}

module "vpc" {
  source             = "./modules/vpc"
  vpc_cidr_block     = "10.0.0.0/16"
  public_subnets     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  private_subnets    = ["10.0.4.0/24", "10.0.5.0/24", "10.0.6.0/24"]
  availability_zones = ["us-west-2a", "us-west-2b", "us-west-2c"]
  vpc_name           = "final-project-vpc"
}

module "ecr" {
  source       = "./modules/ecr"
  ecr_name     = "final-project-django-ecr"
  scan_on_push = true
}

module "eks" {
  source       = "./modules/eks"
  cluster_name = "final-project-eks"
  vpc_id       = module.vpc.vpc_id
  subnet_ids   = module.vpc.private_subnet_ids
}

module "rds" {
  source                 = "./modules/rds"
  name                   = "final-project-db"
  use_aurora             = false
  vpc_id                 = module.vpc.vpc_id
  subnet_ids             = module.vpc.private_subnet_ids
  engine                 = "postgres"
  engine_version         = "15.4"
  parameter_group_family = "postgres15"
  instance_class         = "db.t3.micro"
  multi_az               = false
  db_name                = "mydatabase"
  username               = "myuser"
  password               = var.db_password
}

module "jenkins" {
  source          = "./modules/jenkins"
  admin_password  = var.jenkins_admin_password
  kaniko_role_arn = module.eks.kaniko_role_arn
  github_repo_url = "https://github.com/lassandra85/devops-homeworks.git"
  depends_on      = [module.eks]
}

module "argo_cd" {
  source          = "./modules/argo_cd"
  repo_url        = "https://github.com/lassandra85/devops-homeworks.git"
  target_revision = "final-project"
  depends_on      = [module.eks]
}

module "monitoring" {
  source                 = "./modules/monitoring"
  grafana_admin_password = var.grafana_admin_password
  depends_on             = [module.eks]
}

# Домашнє завдання: AWS EKS, ECR та Helm

## Опис проєкту
Інфраструктура для розгортання Django-застосунку в керованому кластері Kubernetes (Amazon EKS) за допомогою Terraform та Helm.

## Структура проєкту
- `main.tf`, `backend.tf`, `outputs.tf` — коренева конфігурація Terraform (віддалений стан у S3 + блокування DynamoDB).
- `modules/s3-backend` — S3-бакет із версіюванням та таблиця DynamoDB для стейтів.
- `modules/vpc` — мережа VPC з 3 публічними та 3 приватними підмережами, Internet Gateway та NAT Gateway.
- `modules/ecr` — приватний реєстр Docker-образів Amazon ECR із автоматичним скануванням.
- `modules/eks` — керований кластер Kubernetes (Amazon EKS) та група робочих вузлів.
- `charts/django-app` — Helm-чарт для деплою застосунку (`Deployment`, `Service` типу LoadBalancer, `ConfigMap`, `HPA`).

## Команди для розгортання
1. Створення інфраструктури:
   ```bash
   terraform init
   terraform apply
   ```
2. Підключення `kubectl` до кластера:
   ```bash
   aws eks update-kubeconfig --region us-west-2 --name lesson-7-eks
   ```
3. Встановлення застосунку через Helm:
   ```bash
   helm install django-app ./charts/django-app
   ```
4. Очищення ресурсів після перевірки:
   ```bash
   helm uninstall django-app
   terraform destroy
   ```

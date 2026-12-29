# Фінальний проєкт CI/CD & GitOps: Terraform + EKS + ECR + Jenkins + Helm + Argo CD

## Архітектура та схема CI/CD конвеєра

```text
[Developer] --(git push)--> [GitHub (lesson-8-9)]
                                  |
                         (Webhook / Build trigger)
                                  v
                     [Jenkins (Kubernetes Agent)]
                       ├── 1. Kaniko збирає Docker-образ із Dockerfile
                       ├── 2. Пушить образ у Amazon ECR із тегом BUILD_NUMBER
                       └── 3. Оновлює tag у charts/django-app/values.yaml та пушить у Git
                                  |
                         (Автоматичне відстеження)
                                  v
                             [Argo CD]
                       └── Синхронізує оновлений Helm-чарт у кластер Amazon EKS
```

## Структура проєкту
- `main.tf`, `backend.tf`, `outputs.tf` — коренева конфігурація Terraform (S3-бекенд із блокуванням DynamoDB).
- `modules/s3-backend` — S3-бакет із версіюванням та таблиця DynamoDB для зберігання `terraform.tfstate`.
- `modules/vpc` — мережева інфраструктура VPC (3 публічні та 3 приватні підмережі, IGW, NAT Gateway).
- `modules/ecr` — приватний реєстр образів Amazon ECR зі скануванням вразливостей.
- `modules/eks` — керований кластер Kubernetes (Amazon EKS), група робочих вузлів (`t3.medium`) та `aws-ebs-csi-driver`.
- `modules/jenkins` — автоматичне встановлення Jenkins через Helm із підтримкою динамічних Kubernetes-агентів (Kaniko + Git).
- `modules/argo_cd` — автоматичне встановлення Argo CD через Helm та декларативне налаштування `Repository` і `Application` через вкладений Helm-чарт.
- `charts/django-app` — Helm-чарт Django-застосунку (`Deployment`, `Service`, `ConfigMap`, `HPA`).
- `Jenkinsfile`, `Dockerfile`, `app/` — вихідний код застосунку та опис CI-конвеєра.

## 1. Як застосувати Terraform (покроково)

Оскільки S3-бакет для збереження стану створюється цим самим проєктом, на чистому акаунті AWS розгортання виконується у два кроки:

1. **Перший запуск (локальний стейт):** тимчасово закоментуйте блок `backend "s3"` у файлі `backend.tf` і створіть базову інфраструктуру:
   ```bash
   terraform init
   terraform apply
   ```
2. **Увімкнення віддаленого бекенду S3:** після створення S3-бакета й таблиці DynamoDB розкоментуйте `backend.tf` та перенесіть файл стану в хмару:
   ```bash
   terraform init -migrate-state
   ```
3. **Отримання доступу до кластера Kubernetes:**
   ```bash
   aws eks update-kubeconfig --region us-west-2 --name lesson-8-9-eks
   kubectl get nodes
   ```

## 2. Як перевірити роботу Jenkins Job

1. Отримайте URL Jenkins із виводів Terraform (`terraform output jenkins_url`) або через `kubectl get svc -n jenkins`.
2. Увійдіть у веб-інтерфейс за допомогою логіна `admin` та пароля (за замовчуванням `Admin12345!`).
3. Створіть у **Manage Jenkins -> Credentials** два секрети:
   - `github-creds` (Username with password) — логін і Personal Access Token GitHub для пушу змін у `values.yaml`.
   - `aws-credentials` (Secret file / Kubernetes Secret) — файл `~/.aws/credentials` для авторизації Kaniko в Amazon ECR.
4. Створіть нову **Pipeline** job, вкажіть репозиторій `devops-homeworks`, гілку `lesson-8-9` та шлях до `Jenkinsfile`.
5. Натисніть **Build Now** і переконайтеся у логах консолі, що:
   - піднявся динамічний Kubernetes Pod із контейнерами `kaniko` та `git`;
   - образ зібрано й завантажено в ECR (`lesson-8-9-django-ecr:<BUILD_NUMBER>`);
   - у комітах гілки `lesson-8-9` з'явився автоматичний коміт `chore: update image tag to <BUILD_NUMBER>`.

## 3. Як побачити результат в Argo CD

1. Отримайте адресу Argo CD (`terraform output argocd_url`) та початковий пароль адміністратора:
   ```bash
   kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d; echo
   ```
2. Увійдіть у веб-інтерфейс Argo CD (логін `admin`).
3. На головній панелі відображається застосунок **`django-app`** зі статусами **`Synced`** та **`Healthy`**.
4. Після кожного успішного запуску Jenkins Job Argo CD автоматично виявляє новий тег у `charts/django-app/values.yaml` та оновлює поди застосунку в кластері без ручного втручання.
5. Перевірити розгорнуті ресурси застосунку можна командою:
   ```bash
   kubectl get pods,svc,configmap,hpa
   ```

## 4. Очищення ресурсів після перевірки

Щоб уникнути витрат за використання EKS, LoadBalancer та NAT Gateway, після тестування видаліть усі створені ресурси:
```bash
terraform destroy
```

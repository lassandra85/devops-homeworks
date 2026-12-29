# Домашнє завдання: Створення гнучкого Terraform-модуля для баз даних (`modules/rds`)

## Опис проєкту
Універсальний багаторазовий Terraform-модуль `modules/rds`, який дозволяє розгорнути або класичний екземпляр **Amazon RDS** (`use_aurora = false`), або кластер **Amazon Aurora** (`use_aurora = true`) в ізольованих приватних підмережах VPC.

Модуль автоматично створює:
- **DB Subnet Group** (`aws_db_subnet_group`) у приватних підмережах;
- **Security Group** (`aws_security_group`) із автоматичним визначенням порту (`5432` для PostgreSQL або `3306` для MySQL);
- **Parameter Group** (`aws_db_parameter_group` або `aws_rds_cluster_parameter_group`) із базовими параметрами (`max_connections`, `log_statement`, `work_mem`).

---

## Приклад використання модуля

```hcl
module "rds" {
  source                 = "./modules/rds"
  name                   = "app-database"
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
  password               = "ChangeMeStrongPass123!"
}
```

---

## Як змінити тип БД, рушій (`engine`) та клас інстансу

### 1. Перемикання між звичайною RDS та Aurora Cluster
- **Для звичайної RDS (PostgreSQL / MySQL):**
  ```hcl
  use_aurora             = false
  engine                 = "postgres"
  engine_version         = "15.4"
  parameter_group_family = "postgres15"
  instance_class         = "db.t3.micro"
  ```
- **Для Amazon Aurora Cluster:**
  ```hcl
  use_aurora             = true
  engine                 = "aurora-postgresql"
  engine_version         = "15.4"
  parameter_group_family = "aurora-postgresql15"
  instance_class         = "db.r6g.large"
  ```

### 2. Перемикання між PostgreSQL та MySQL
- **Для MySQL (RDS):** змініть `engine = "mysql"`, `engine_version = "8.0"`, `parameter_group_family = "mysql8.0"`. Модуль автоматично відкриє порт `3306` у Security Group.
- **Для Aurora MySQL:** змініть `use_aurora = true`, `engine = "aurora-mysql"`, `engine_version = "8.0.mysql_aurora.3.04.0"`, `parameter_group_family = "aurora-mysql8.0"`.

---

## Опис усіх змінних модуля `modules/rds`

| Змінна | Тип | За замовчуванням | Опис |
| :--- | :--- | :--- | :--- |
| `name` | `string` | `"app-database"` | Базове ім'я для ідентифікаторів БД, Subnet Group та Security Group |
| `use_aurora` | `bool` | `false` | `true` — створює Aurora Cluster + writer; `false` — створює звичайний `aws_db_instance` |
| `vpc_id` | `string` | *(обов'язкова)* | ID віртуальної мережі VPC |
| `subnet_ids` | `list(string)` | *(обов'язкова)* | Список приватних підмереж для розміщення бази даних |
| `allowed_cidr_blocks` | `list(string)` | `["10.0.0.0/16"]` | CIDR-блоки мереж, яким дозволено підключатися до порту БД |
| `engine` | `string` | `"postgres"` | Тип рушія БД (`postgres`, `mysql`, `aurora-postgresql`, `aurora-mysql`) |
| `engine_version` | `string` | `"15.4"` | Версія обраного рушія БД |
| `parameter_group_family` | `string` | `"postgres15"` | Сімейство параметрів БД для Parameter Group |
| `instance_class` | `string` | `"db.t3.micro"` | Клас обчислювального інстансу бази даних |
| `allocated_storage` | `number` | `20` | Розмір диска в ГБ (застосовується лише для `use_aurora = false`) |
| `multi_az` | `bool` | `false` | Розгортання резервної репліки в іншій зоні доступності (для RDS) |
| `db_name` | `string` | `"mydatabase"` | Ім'я бази даних, яка створюється під час ініціалізації |
| `username` | `string` | `"myuser"` | Логін адміністратора бази даних |
| `password` | `string` | *(обов'язкова)* | Пароль адміністратора бази даних (`sensitive = true`) |
| `max_connections` | `string` | `"100"` | Максимальна кількість одночасних підключень до БД |
| `log_statement` | `string` | `"ddl"` | Рівень логування SQL-запитів (`none`, `ddl`, `mod`, `all`) |
| `work_mem` | `string` | `"4096"` | Обсяг пам'яті на операцію сортування/хешування в КБ |

---

## Команди для запуску та очищення

1. **Форматування та перевірка валідності коду:**
   ```bash
   terraform fmt -recursive
   terraform init -backend=false
   terraform validate
   ```
2. **Розгортання інфраструктури в AWS:**
   *(На чистому акаунті спочатку закоментуйте `backend.tf` для локального стейту, створіть ресурси, а потім виконайте `terraform init -migrate-state`)*:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```
3. **Видалення ресурсів після перевірки (щоб уникнути витрат):**
   ```bash
   terraform destroy
   ```

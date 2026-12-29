variable "name" {
  description = "Базове ім'я для ресурсів бази даних"
  type        = string
  default     = "app-database"
}

variable "use_aurora" {
  description = "Якщо true — створюється Aurora Cluster, якщо false — звичайний RDS instance"
  type        = bool
  default     = false
}

variable "vpc_id" {
  description = "ID VPC, у якій розгортається база даних"
  type        = string
}

variable "subnet_ids" {
  description = "Список ID приватних підмереж для DB Subnet Group"
  type        = list(string)
}

variable "allowed_cidr_blocks" {
  description = "Список CIDR-блоків, яким дозволено підключатися до БД"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "engine" {
  description = "Рушій БД (postgres / mysql для RDS або aurora-postgresql / aurora-mysql для Aurora)"
  type        = string
  default     = "postgres"
}

variable "engine_version" {
  description = "Версія рушія бази даних"
  type        = string
  default     = "15.4"
}

variable "parameter_group_family" {
  description = "Сімейство параметрів БД (наприклад, postgres15 або aurora-postgresql15)"
  type        = string
  default     = "postgres15"
}

variable "instance_class" {
  description = "Клас інстансу бази даних (наприклад, db.t3.micro або db.r6g.large)"
  type        = string
  default     = "db.t3.micro"
}

variable "allocated_storage" {
  description = "Обсяг диска в ГБ (тільки для звичайної RDS)"
  type        = number
  default     = 20
}

variable "multi_az" {
  description = "Увімкнення відмовостійкості Multi-AZ (для звичайної RDS)"
  type        = bool
  default     = false
}

variable "db_name" {
  description = "Назва бази даних, яка створюється при старті"
  type        = string
  default     = "mydatabase"
}

variable "username" {
  description = "Ім'я головного користувача БД"
  type        = string
  default     = "myuser"
}

variable "password" {
  description = "Пароль головного користувача БД"
  type        = string
  sensitive   = true
}

variable "max_connections" {
  description = "Максимальна кількість одночасних підключень до БД"
  type        = string
  default     = "100"
}

variable "log_statement" {
  description = "Рівень логування SQL-запитів (none, ddl, mod, all)"
  type        = string
  default     = "ddl"
}

variable "work_mem" {
  description = "Обсяг оперативної пам'яті на операцію сортування/хешування в КБ"
  type        = string
  default     = "4096"
}

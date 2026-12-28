variable "zone" {
  description = "Зона доступности"
  type        = string
  default     = "ru-central1-a"
}
variable "mysql_password" {
  description = "Пароль пользователя MySQL"
  type        = string
  sensitive   = true
}
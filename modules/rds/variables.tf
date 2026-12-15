variable "project" {}
variable "subnet_ids" { type = list(string) }
variable "security_groups" { type = list(string) }
variable "db_username" {}
variable "db_password" {}

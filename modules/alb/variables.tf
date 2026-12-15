variable "name" {}
variable "internal" { type = bool }
variable "vpc_id" {}
variable "subnet_ids" { type = list(string) }
variable "security_groups" { type = list(string) }
variable "target_port" { type = number }

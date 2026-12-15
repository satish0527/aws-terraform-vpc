variable "name" {}
variable "subnet_ids" { type = list(string) }
variable "security_groups" { type = list(string) }
variable "target_group_arn" {}
variable "user_data_file" {}
variable "instance_type" {}
variable "key_name" { default = null }
variable "associate_public_ip" {
  type    = bool
  default = false
}

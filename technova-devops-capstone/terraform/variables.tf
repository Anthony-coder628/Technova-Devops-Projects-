variable "aws_region" { type = string }
variable "project_name" { type = string }
variable "vpc_cidr" { type = string }
variable "public_subnets" { type = list(string) }
variable "private_subnets" { type = list(string) }
variable "instance_type" { type = string }
variable "db_username" { type = string }
variable "db_password" { type = string sensitive = true }
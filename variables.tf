variable "aws_region"    { default = "ap-south-1" }
variable "project_name"  { default = "devops-multitier" }
variable "vpc_cidr"      { default = "10.0.0.0/16" }
variable "azs"           { default = ["ap-south-1a", "ap-south-1b"] }
variable "public_cidrs"  { default = ["10.0.1.0/24", "10.0.2.0/24"] }
variable "private_cidrs" { default = ["10.0.11.0/24", "10.0.12.0/24"] }
variable "instance_type" { default = "t3.micro" }
variable "my_ip_cidr"    { type = string }

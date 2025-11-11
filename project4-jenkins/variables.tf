variable "vpc_id" {
  type = string
}

variable "public_subnet_id" {
  type = string
}

variable "my_ip_cidr" {
  type    = string
  default = "0.0.0.0/0" # tighten later
}

variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "cluster_name" {
  type    = string
  default = "lab-eks"
}
variable "vpc_id"       { type = string }
variable "public_subnet_ids" { type = list(string) }

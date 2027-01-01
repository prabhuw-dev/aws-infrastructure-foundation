variable "vpc_id" {
  type = string
}

variable "public_subnets" {
  type = list(string)
}

variable "private_subnets" {
  type = list(string)
}

variable "internet_cidr_block" {
  type = string
  default = "0.0.0.0/0"
}

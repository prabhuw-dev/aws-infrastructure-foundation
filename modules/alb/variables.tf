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

variable "my_ip" {
  type = string
  default = "122.171.18.72"
}

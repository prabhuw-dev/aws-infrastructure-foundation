variable "aws_region" {
  type = string
  default = "us-east-2"
}

variable "vpc_cidr_block" {
  type = string
  default = "10.0.0.0/16"
}

variable "internet_cidr_block" {
  type = string
  default = "0.0.0.0/0"
}

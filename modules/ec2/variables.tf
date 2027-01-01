variable "vpc_id" {
  type = string
}

variable "ubuntu_ami" {
  type = string
  default = "ami-0773eb3f4f25fa30d"
}

variable "private_subnets" {
  type = list(string)
}

variable "alb_tg_arn" {
  type = string
}

variable "alb_sg_id" {
  type = string
}

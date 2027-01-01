data "aws_availability_zones" "aws_azs" {
  state = "available"
}

data "aws_vpc" "main" {}

data "aws_subnets" "public" {
  filter {
    name = "vpc-id"
    values = [aws_vpc.main.id]
  }

  tags = {
    Tier = "public"
  }
}

data "aws_subnets" "private" {
  filter {
    name = "vpc-id"
    values = [aws_vpc.main.id]
  }

  tags = {
    Tier = "private"
  }
}

output "aws_vpc" {
  value = data.aws_vpc.main
}

output "availibility_zones" {
  value = data.aws_availability_zones.aws_azs.zone_ids
}

output "subnet_ids" {
  value = data.aws_subnets.all.ids
}

output "private_subnets" {
  value = data.aws_subnets.private
}

output "alb_tg" {
  value = module.alb.alb_tg
}

output "alb_sg" {
  value = module.alb.alb_sg
}

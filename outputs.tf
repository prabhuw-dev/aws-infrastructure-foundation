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
  value = aws_vpc.main
}

output "availibility_zones" {
  value = data.aws_availability_zones.aws_azs.zone_ids
}

output "public_subnets" {
  value = data.aws_subnets.public
}

output "private_subnets" {
  value = data.aws_subnets.private
}

output "alb_tg_arn" {
  value = module.alb.alb_tg_arn
}

output "alb_sg_id" {
  value = module.alb.alb_sg_id
}

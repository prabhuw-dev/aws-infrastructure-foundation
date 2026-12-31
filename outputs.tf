data "aws_vpc" "main" {

}

data "aws_availability_zones" "aws_azs" {
  state = "available"
}

data "aws_subnets" "all" {

}

output "vpc_id" {
  type = string
  value = data.aws_vpc.main.id
}

output "availibility_zones" {
  type = list(string)
  value = data.aws_availability_zones.aws_azs.zone_ids
}

output "subnet_ids" {
  type =  list(string)
  value = data.aws_subnets.all.ids
}

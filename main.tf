resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr_block

  tags = {
    Name = "main"
  }
}

locals {
  azs = data.aws_availability_zones.aws_azs.zone_ids
}

resource "aws_subnet" "public" {
  for_each = toset(local.azs)
  vpc_id = aws_vpc.main.id
  availability_zone_id = each.key
  cidr_block = cidrsubnet(aws_vpc.main.cidr_block, 4, index(local.azs, each.key))
  map_public_ip_on_launch = true

  tags = {
    Name = "public-subnet-${each.key}"
    Tier = "public"
  }
}

resource "aws_subnet" "private" {
  for_each = toset(local.azs)
  vpc_id = aws_vpc.main.id
  availability_zone_id = each.key
  cidr_block = cidrsubnet(aws_vpc.main.cidr_block, 4, index(local.azs, each.key) + length(local.azs))

  tags = {
    Name = "private-subnet-${each.key}"
    Tier = "private"
  }
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.main.id
  depends_on = [ aws_internet_gateway.main_igw ]

  route {
    cidr_block = var.internet_cidr_block
    gateway_id = aws_internet_gateway.main_igw.id
  }

  route {
    cidr_block = var.vpc_cidr_block
    gateway_id = "local"
  }

  tags = {
    Name = "public-route-table"
  }
}

resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.main.id
  depends_on = [ aws_nat_gateway.regional_nat ]

  route {
    cidr_block = var.internet_cidr_block
    gateway_id = aws_nat_gateway.regional_nat.id
  }

  tags = {
    Name = "private-route-table"
  }

}

resource "aws_route_table_association" "public_rt_assosc" {
  for_each = toset(local.azs)
  subnet_id = aws_subnet.public[each.key].id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "private_rt_assosc" {
  for_each = toset(local.azs)
  subnet_id = aws_subnet.private[each.key].id
  route_table_id = aws_route_table.private_rt.id
}

resource "aws_internet_gateway" "main_igw" {
  vpc_id = aws_vpc.main.id
}

resource "aws_nat_gateway" "regional_nat" {
  vpc_id = aws_vpc.main.id
  availability_mode = "regional"
  depends_on = [ aws_internet_gateway.main_igw ]
}

module "alb" {
  source = "./modules/alb"

  public_subnets = data.aws_subnets.public.ids
  private_subnets = data.aws_subnets.private.ids
  vpc_id = data.aws_vpc.main.id
}

module "ec2" {
  source = "./modules/ec2"

  vpc_id = data.aws_vpc.main.id
  private_subnets = data.aws_subnets.private.ids
  alb_tg_arn = module.alb.alb_tg_arn
  alb_sg_id = module.alb.alb_sg_id
}

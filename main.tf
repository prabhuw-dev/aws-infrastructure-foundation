
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "main"
  }
}

resource "aws_subnet" "public" {
  vpc_id = aws_vpc.main.id
  cidr_block = "10.0.0.0/24"

  tags = {
    name = "PublicSubnet"
  }
}

resource "aws_subnet" "private" {
  vpc_id = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"

  tags = {
    name = "PrivateSubnet"
  }
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main_igw.id
  }

  route {
    cidr_block = "10.0.0.0/16"
    gateway_id = "local"
  }

  tags = {
    Name = "PublicRouteTable"
  }
}

resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.public_nat.id
  }

  tags = {
    Name = "PrivateRouteTable"
  }

  depends_on = [ aws_nat_gateway.public_nat ]
}

resource "aws_route_table_association" "public_rt_assosc" {
  route_table_id = aws_route_table.public_rt.id
  subnet_id = aws_subnet.public.id
}

resource "aws_route_table_association" "private_rt_assosc" {
  route_table_id = aws_route_table.private_rt.id
  subnet_id = aws_subnet.private.id
}

resource "aws_internet_gateway" "main_igw" {
  vpc_id = aws_vpc.main.id
}

resource "aws_internet_gateway_attachment" "main_igw_att" {
  internet_gateway_id = aws_internet_gateway.main_igw.id
  vpc_id = aws_vpc.main.id
}

resource "aws_eip" "nat" {
  domain = "vpc"
}

resource "aws_nat_gateway" "public_nat" {
  vpc_id = aws_vpc.main.id
  availability_mode = "regional"
  depends_on = [ aws_internet_gateway.main_igw ]
}

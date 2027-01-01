resource "aws_alb" "main" {
  name = "app-alb"
  internal = false
  load_balancer_type = "application"
  security_groups = [aws_security_group.alb_sg.id]
  subnets = [for subnet_id in var.private_subnets : subnet_id]
}

resource "aws_alb_target_group" "alb_tg" {
  name = "ec2-alb-tg"
  port = 80
  protocol = "tcp"
  vpc_id = var.vpc_id
  target_type = "instance"
}

resource "aws_alb_listener" "alb_listener_http" {
  load_balancer_arn = aws_alb.main.arn
  port = 80
  protocol = "tcp"

  default_action {
    type = "forward"
    target_group_arn = aws_alb_target_group.alb_tg.arn
  }
}

resource "aws_security_group" "alb_sg" {
  vpc_id = var.vpc_id

  ingress {
    description = "http"
    protocol = "tcp"
    from_port = 80
    to_port = 80
    cidr_blocks = [var.internet_cidr_block]
  }

  ingress {
    description = "https"
    protocol = "tcp"
    from_port = 443
    to_port = 443
    cidr_blocks = [var.internet_cidr_block]
  }

  ingress {
    description = "ssh"
    protocol = "tcp"
    from_port = 22
    to_port = 22
    cidr_blocks = ["122.171.18.72"]
  }

  egress {
    protocol = "-1"
    from_port = 0
    to_port = 0
    cidr_blocks = [var.internet_cidr_block]
  }
}

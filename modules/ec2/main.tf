resource "aws_launch_template" "ec2_launch_template" {
  image_id = var.ubuntu_ami
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  user_data = filebase64("${path.module}/userdata.sh")

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "compute"
  }
}

resource "aws_autoscaling_group" "ec2_asg" {
  min_size = 1
  max_size = 2
  desired_capacity = 1
  vpc_zone_identifier = [for subnet_id in var.private_subnets: subnet_id] #instances in private subnets only

  launch_template {
    id = aws_launch_template.ec2_launch_template.id
  }
}

resource "aws_autoscaling_attachment" "asg_attachment" {
  autoscaling_group_name = aws_autoscaling_group.ec2_asg.name
  lb_target_group_arn = var.alb_tg_arn
}

resource "aws_security_group" "ec2_sg" {
  vpc_id = var.vpc_id

  ingress {
    protocol = "HTTP"
    from_port = 80
    to_port = 80
    security_groups = [var.alb_sg_id]
  }

  egress {
    protocol = "-1"
    from_port = 0
    to_port = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
}

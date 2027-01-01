resource "aws_launch_template" "ec2_launch_template" {
  image_id = var.ubuntu_ami
  instance_type = "t3.micro"
  security_group_names = [aws_security_group.ec2_sg]
  user_data = filebase64("${path.module}/userdata.sh")

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "compute"
  }
}

resource "aws_autoscaling_group" "ec2_asg" {
  for_each = toset(var.private_subnets)
  min_size = 0
  max_size = 2
  desired_capacity = 0
  vpc_zone_identifier = [each.key] #instances in private subnets only

  launch_template {
    id = aws_launch_template.ec2_launch_template.id
  }
}

resource "aws_autoscaling_attachment" "asg_attachment" {
  autoscaling_group_name = aws_autoscaling_group.ec2_asg.name
}

resource "aws_security_group" "ec2_sg" {
  vpc_id = var.vpc_id

  ingress {
    protocol = "-1"
    from_port = 0
    to_port = 0
    security_groups = [aws_security_group.alb_sg.id]
  }

  egress {
    protocol = "-1"
    from_port = 0
    to_port = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
}

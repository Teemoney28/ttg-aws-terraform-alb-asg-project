####################################################
# Application Load Balancer
####################################################

resource "aws_lb" "ttg_alb" {

  name = "ttg-alb"

  internal = false

  load_balancer_type = "application"

  security_groups = [
    aws_security_group.alb_sg.id
  ]

  subnets = [
    aws_subnet.public_subnet_1.id,
    aws_subnet.public_subnet_2.id
  ]

  enable_deletion_protection = false

  tags = {
    Name = "TTG-ALB"
  }

}
####################################################
# Target Group
####################################################

resource "aws_lb_target_group" "ttg_tg" {

  name = "ttg-target-group"

  port = 80

  protocol = "HTTP"

  vpc_id = aws_vpc.ttg_vpc.id

  target_type = "instance"

  health_check {

    path = "/"

    protocol = "HTTP"

    matcher = "200"

    interval = 30

    timeout = 5

    healthy_threshold = 3

    unhealthy_threshold = 3

  }

  tags = {
    Name = "TTG-TG"
  }

}

####################################################
# HTTP Listener
####################################################

resource "aws_lb_listener" "http" {

  load_balancer_arn = aws_lb.ttg_alb.arn

  port = 80

  protocol = "HTTP"

  default_action {

    type = "forward"

    target_group_arn = aws_lb_target_group.ttg_tg.arn

  }

}
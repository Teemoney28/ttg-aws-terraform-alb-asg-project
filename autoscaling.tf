####################################################
# Auto Scaling Group
####################################################

resource "aws_autoscaling_group" "ttg_asg" {

  name = "ttg-asg"

  desired_capacity = 1
  min_size         = 1
  max_size         = 2

  vpc_zone_identifier = [
    aws_subnet.public_subnet_1.id,
    aws_subnet.public_subnet_2.id
  ]

  launch_template {
    id      = aws_launch_template.ttg_launch_template.id
    version = "$Latest"
  }

  target_group_arns = [
    aws_lb_target_group.ttg_tg.arn
  ]

  health_check_type         = "ELB"
  health_check_grace_period = 120

  force_delete = true

  tag {

    key                 = "Name"
    value               = "TTG-ASG-Instance"
    propagate_at_launch = true

  }

}
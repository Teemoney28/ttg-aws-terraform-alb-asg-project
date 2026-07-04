output "vpc_id" {
  value = aws_vpc.ttg_vpc.id
}

output "public_subnet_1" {
  value = aws_subnet.public_subnet_1.id
}

output "public_subnet_2" {
  value = aws_subnet.public_subnet_2.id
}
output "alb_security_group_id" {
  value = aws_security_group.alb_sg.id
}

output "web_security_group_id" {
  value = aws_security_group.web_sg.id
}
#####################################################
# EC2 Outputs
#####################################################
output "alb_dns_name" {
  value = aws_lb.ttg_alb.dns_name
}


output "alb_arn" {
  value = aws_lb.ttg_alb.arn
}
output "asg_name" {
  value = aws_autoscaling_group.ttg_asg.name
}
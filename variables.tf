variable "aws_region" {

  default = "us-east-1"

}

variable "project_name" {

  default = "TTG Contracting Solution LLC"

}

variable "environment" {

  default = "production"

}
variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_subnet_1_cidr" {
  default = "10.0.1.0/24"
}

variable "public_subnet_2_cidr" {
  default = "10.0.2.0/24"
}
#####################################################
# EC2 Variables
#####################################################

variable "instance_type" {

  description = "EC2 Instance Type"

  type = string

  default = "t3.micro"

}
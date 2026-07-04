resource "aws_vpc" "ttg_vpc" {

  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "TTG-VPC"
  }

}
resource "aws_internet_gateway" "ttg_igw" {

  vpc_id = aws_vpc.ttg_vpc.id

  tags = {
    Name = "TTG-IGW"
  }

}
resource "aws_subnet" "public_subnet_1" {

  vpc_id                  = aws_vpc.ttg_vpc.id
  cidr_block              = var.public_subnet_1_cidr
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "TTG-Public-Subnet-1"
  }

}
resource "aws_subnet" "public_subnet_2" {

  vpc_id                  = aws_vpc.ttg_vpc.id
  cidr_block              = var.public_subnet_2_cidr
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true

  tags = {
    Name = "TTG-Public-Subnet-2"
  }

}
resource "aws_route_table" "public_rt" {

  vpc_id = aws_vpc.ttg_vpc.id

  route {

    cidr_block = "0.0.0.0/0"

    gateway_id = aws_internet_gateway.ttg_igw.id

  }

  tags = {
    Name = "TTG-Public-RouteTable"
  }

}
resource "aws_route_table_association" "public_subnet_1_assoc" {

  subnet_id = aws_subnet.public_subnet_1.id

  route_table_id = aws_route_table.public_rt.id

}
resource "aws_route_table_association" "public_subnet_2_assoc" {

  subnet_id = aws_subnet.public_subnet_2.id

  route_table_id = aws_route_table.public_rt.id

}
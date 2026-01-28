resource "aws_vpc" "vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "${var.site_name}-vpc"
  }
}
resource "aws_subnet" "public" {
  vpc_id     = aws_vpc.vpc.id
  cidr_block = "10.0.1.0/24"
  tags = {
    Name = "${var.site_name}-public-subnet"
  }
}
resource "aws_internet_gateway" "ig" {
  vpc_id = aws_vpc.vpc.id
  tags = {
    Name = "${var.site_name}-ig"
  }
}
resource "aws_route_table" "rt" {
  vpc_id = aws_vpc.vpc.id
  tags = {
    Name = "${var.site_name}-rt"
  }
}
resource "aws_route" "public_access" {
  route_table_id         = aws_route_table.rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.ig.id
}
resource "aws_security_group" "sg_ec2" {
  vpc_id = aws_vpc.vpc.id
  tags = {
    Name = "${var.site_name}-sg-ec2"
  }
}
resource "aws_eip" "ip" {
  domain = "vpc"
  tags = {
    Name = "${var.site_name}-ip"
  }
}

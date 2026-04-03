resource "aws_vpc" "demomodulevpc" {
  cidr_block = var.vpc_cidr
  enable_dns_hostnames = true
  tags = {
    "Name" = var.vpc_name
    "owner" = var.owner
    "Env" = var.env
  }
}

resource "aws_internet_gateway" "demomoduleIGW" {
  vpc_id = aws_vpc.demomodulevpc.id
  tags = {
    "Name" = "${var.vpc_name}-IGW"
  }
}
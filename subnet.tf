resource "aws_subnet" "demoPublicSubnet" {
  count             = length(var.publicsubnetcidr)
  vpc_id            = aws_vpc.demomodulevpc.id
  cidr_block        = element(var.publicsubnetcidr, count.index)
  availability_zone = element(var.az, count.index)
  tags = {
    "Name" = "${var.vpc_name}-PublicSubnet-${count.index + 1}"
  }
}

resource "aws_subnet" "demoPrivateSubnet" {
  count             = length(coalesce(var.privatesubnetcidr, []))
  vpc_id            = aws_vpc.demomodulevpc.id
  cidr_block        = element(var.privatesubnetcidr, count.index)
  availability_zone = element(var.az, count.index)
  tags = {
    "Name" = "${var.vpc_name}-PrivateSubnet-${count.index + 1}"
  }
}

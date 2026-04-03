resource "aws_route_table" "demomodulepublicRTB" {
  vpc_id = aws_vpc.demomodulevpc.id
  tags = {
    "Name" = "${var.vpc_name}-PublicRTB"
  }
  route {
    gateway_id = aws_internet_gateway.demomoduleIGW.id
    cidr_block = "0.0.0.0/0"
  }
}

resource "aws_route_table" "demomoduleprivateRTB" {
  count  = var.owner == "Polaris" ? 1 : 0
  vpc_id = aws_vpc.demomodulevpc.id
  tags = {
    "Name" = "${var.vpc_name}-PrivateRTB"
  }
}
resource "aws_route" "module_private_route" {
  count                  = var.env == "Prod" ? 1 : 0
  route_table_id         = aws_route_table.demomoduleprivateRTB.0.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = var.NGW
}
resource "aws_route_table_association" "demomodulepublicAssociate" {
  count          = length(var.publicsubnetcidr)
  route_table_id = aws_route_table.demomodulepublicRTB.id
  subnet_id      = element(aws_subnet.demoPublicSubnet.*.id, count.index)
}
resource "aws_route_table_association" "demomoduleprivateAssociate" {
  count          = length(coalesce(var.privatesubnetcidr, []))
  route_table_id = aws_route_table.demomoduleprivateRTB.0.id
  subnet_id      = element(aws_subnet.demoPrivateSubnet.*.id, count.index)
}

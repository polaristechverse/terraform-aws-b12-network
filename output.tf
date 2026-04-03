output "vpc_id" {
  value = aws_vpc.demomodulevpc.id
}

output "vpcname" {
  value = var.vpc_name
}

output "env" {
  value = var.env
}

output "PublicSubnet-1" {
  value = aws_subnet.demoPublicSubnet.0.id
}

output "PublicSubnetIDs" {
  value = aws_subnet.demoPublicSubnet.*.id
}

output "PrivateSubnetIDs" {
  value = aws_subnet.demoPrivateSubnet.*.id
}

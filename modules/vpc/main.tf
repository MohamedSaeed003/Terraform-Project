resource "aws_vpc" "my_vpc" {
  cidr_block = var.cidr_block
  tags = {
      Name = var.vpc_name
  }
}
resource "aws_subnet" "my_subnet" {
  count = length(var.subnet_cidr)
  vpc_id     = aws_vpc.my_vpc.id
  cidr_block = var.subnet_cidr[count.index]
  availability_zone = var.availability_zone[count.index]
  tags = {
      Name = var.subnet_name[count.index]
  }
}
resource "aws_internet_gateway" "my_igw" {
  vpc_id = aws_vpc.my_vpc.id    
}
resource "aws_eip" "my_eip" {}
resource "aws_nat_gateway" "my_nat" {
  allocation_id = aws_eip.my_eip.id
  subnet_id = aws_subnet.my_subnet[0].id
}
resource "aws_route_table" "my_route_table" {
  count = length(var.subnet_cidr)
  vpc_id = aws_vpc.my_vpc.id
  dynamic "route" {
    for_each = count.index < 2 ? [1] : []
    content {
      cidr_block = "0.0.0.0/0"
      gateway_id = aws_internet_gateway.my_igw.id
    }
  }
  dynamic "route" {
    for_each = count.index >= 2 ? [1] : []
    content {
      cidr_block = "0.0.0.0/0"
      nat_gateway_id = aws_nat_gateway.my_nat.id
    }
  }
  tags = {
      Name = "rt-${var.subnet_name[count.index]}"
  }
}
resource "aws_route_table_association" "my_route_table_association" {
  count = length(var.subnet_cidr)
  subnet_id      = aws_subnet.my_subnet[count.index].id
  route_table_id = aws_route_table.my_route_table[count.index].id
}

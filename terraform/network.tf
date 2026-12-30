resource "aws_eip" "my-eip" {
  domain = "vpc"
  tags = {
    Name = "app-nat-eip"
  }
}

resource "aws_nat_gateway" "my-nat-gateway" {
  allocation_id = aws_eip.my-eip.id
  subnet_id     = aws_subnet.public-subnet[keys(var.public_subnets)[0]].id
  depends_on    = [aws_internet_gateway.my-igw]
}
resource "aws_route_table" "private_app" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.main.id
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-private-app-route-table"
      Tier = "Private-App"
    }
  )
}

resource "aws_route_table_association" "private_app_az1" {
  route_table_id = aws_route_table.private_app.id
  subnet_id      = aws_subnet.private_app_az1.id
}

resource "aws_route_table_association" "private_app_az2" {
  route_table_id = aws_route_table.private_app.id
  subnet_id      = aws_subnet.private_app_az2.id
}

output "vpc_id" {
  description = "ID of the main VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_az1_id" {
  description = "ID of the public subnet in AZ1"
  value       = aws_subnet.public_az1.id
}

output "public_subnet_az2_id" {
  description = "ID of the public subnet in AZ2"
  value       = aws_subnet.public_az2.id
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.main.id
}

output "public_route_table_id" {
  description = "ID of the public route table"
  value       = aws_route_table.public.id
}

output "private_app_subnet_az1_id" {
  description = "ID of the private application subnet in AZ1"
  value       = aws_subnet.private_app_az1.id
}

output "private_app_subnet_az2_id" {
  description = "ID of the private application subnet in AZ2"
  value       = aws_subnet.private_app_az2.id
}

output "private_db_subnet_az1_id" {
  description = "ID of the private database subnet in AZ1"
  value       = aws_subnet.private_db_az1.id
}

output "private_db_subnet_az2_id" {
  description = "ID of the private database subnet in AZ2"
  value       = aws_subnet.private_db_az2.id
}

output "nat_gateway_id" {
  description = "ID of the NAT Gateway"
  value       = aws_nat_gateway.main.id
}

output "nat_gateway_eip" {
  description = "Elastic IP address of the NAT Gateway"
  value       = aws_eip.nat.public_ip
}

output "private_app_route_table_id" {
  description = "ID of the private application route table"
  value       = aws_route_table.private_app.id
}

output "alb_security_group_id" {
  description = "ID of the ALB security group"
  value       = aws_security_group.alb.id
}

output "app_security_group_id" {
  description = "ID of the application security group"
  value       = aws_security_group.app.id
}

output "db_security_group_id" {
  description = "ID of the database security group"
  value       = aws_security_group.db.id
}

output "db_subnet_group_name" {
  description = "Name of the RDS subnet group"
  value       = aws_db_subnet_group.main.name
}

output "rds_endpoint" {
  description = "RDS database endpoint"
  value       = aws_db_instance.main.address
}

output "rds_port" {
  description = "RDS database port"
  value       = aws_db_instance.main.port
}

output "ec2_role_name" {
  description = "Name of the EC2 IAM role"
  value       = aws_iam_role.ec2.name
}

output "ec2_instance_profile_name" {
  description = "Name of the EC2 instance profile"
  value       = aws_iam_instance_profile.ec2.name
}

output "app_instance_az1_id" {
  description = "ID of the application EC2 instance in AZ1"
  value       = aws_instance.app_az1.id
}

output "app_instance_az2_id" {
  description = "ID of the application EC2 instance in AZ2"
  value       = aws_instance.app_az2.id
}
output "app_instance_az1_private_ip" {
  description = "Private IP of the application EC2 instance in AZ1"
  value       = aws_instance.app_az1.private_ip
}

output "app_instance_az2_private_ip" {
  description = "Private IP of the application EC2 instance in AZ2"
  value       = aws_instance.app_az2.private_ip
}

output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = aws_lb.app.dns_name
}


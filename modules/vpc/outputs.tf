# Output the VPC ID
output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.vpc.id
}

# Output the public subnet IDs
output "public_subnet_ids" {
  description = "The IDs of the public subnets"
  value       = [aws_subnet.public_subnet_1a.id, aws_subnet.public_subnet_1b.id]
}

# Output the private subnet IDs
output "private_subnet_ids" {
  description = "The IDs of the private subnets"
  value       = [aws_subnet.private_subnet_1a.id, aws_subnet.private_subnet_1b.id]
}


output "private_database_subnet_ids" {
  description = "The IDs of the private database subnets"
  value       = [aws_subnet.private_database_subnet_1a.id, aws_subnet.private_database_subnet_1b.id]
  
}



# Output the Internet Gateway ID
output "internet_gateway_id" {
  description = "The ID of the Internet Gateway"
  value       = aws_internet_gateway.igw.id
}

# Output the NAT Gateway IDs
output "nat_gateway_ids" {
  description = "The IDs of the NAT Gateways"
  value       = [aws_nat_gateway.natgw_1a.id, aws_nat_gateway.natgw_1b.id]
}

# Output the public route table ID
output "public_route_table_id" {
  description = "The ID of the public route table"
  value       = aws_route_table.public_route_table.id
}

# Output the private route table IDs
output "private_route_table_ids" {
  description = "The IDs of the private route tables"
  value       = [aws_route_table.private_route_table_1a.id, aws_route_table.private_route_table_1b.id]
}
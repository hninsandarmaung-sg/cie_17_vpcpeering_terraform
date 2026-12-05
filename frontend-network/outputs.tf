#############################################################
# frontend VPC 
#############################################################

output "vpc_id" {
  description = "The ID of the frontend VPC"
  value       = aws_vpc.frontend_vpc.id
}

#############################################################
# frontend public subnets
#############################################################

output "frontend_public_subnet_cidr" {
  description = "IPv4 CIDR blocks of the frontend public subnets"

  value = [
    aws_subnet.frontend_public_subnet01.cidr_block,
    aws_subnet.frontend_public_subnet02.cidr_block,
    aws_subnet.frontend_public_subnet03.cidr_block,
  ]
}

output "frontend_public_subnet01_id" {
  description = "The ID of the first frontend public subnet"
  value       = aws_subnet.frontend_public_subnet01.id
}

output "frontend_public_subnet02_id" {
  description = "The ID of the second frontend public subnet"
  value       = aws_subnet.frontend_public_subnet02.id
}

output "frontend_public_subnet03_id" {
  description = "The ID of the third frontend public subnet"
  value       = aws_subnet.frontend_public_subnet03.id
}


#############################################################
# frontend private subnets
#############################################################

output "frontend_private_subnet_cidr" {
  description = "IPv4 CIDR blocks of the frontend private subnets"

  value = [
    aws_subnet.frontend_private_subnet01.cidr_block,
    aws_subnet.frontend_private_subnet02.cidr_block,
    aws_subnet.frontend_private_subnet03.cidr_block,
  ]
}


output "frontend_private_subnet01_id" {
  description = "The ID of the first frontend private subnet"
  value       = aws_subnet.frontend_private_subnet01.id
}

output "frontend_private_subnet02_id" {
  description = "The ID of the second frontend private subnet"
  value       = aws_subnet.frontend_private_subnet02.id
}

output "frontend_private_subnet03_id" {
  description = "The ID of the third frontend private subnet"
  value       = aws_subnet.frontend_private_subnet03.id
}

#############################################################
# IGW and Route Table
#############################################################

output "igw_id" {
  description = "The ID of the frontend Internet Gateway"
  value       = aws_internet_gateway.frontend_igw.id
}

output "nat_gateway_id" {
  description = "The ID of the frontend NAT Gateway"
  value       = aws_nat_gateway.frontend_nat_gw.id
}


output "frontend_private_rtb01_id" {
  description = "The ID of the frontend private route table"
  value       = aws_route_table.frontend_private_rtb01.id
}

output "frontend_private_rtb02_id" {
  description = "The ID of the frontend private route table"
  value       = aws_route_table.frontend_private_rtb02.id
}

output "frontend_private_rtb03_id" {
  description = "The ID of the frontend private route table"
  value       = aws_route_table.frontend_private_rtb03.id
}
#############################################################
# Backend VPC 
#############################################################

output "vpc_id" {
  description = "The ID of the backend VPC"
  value       = aws_vpc.backend_vpc.id
}

#############################################################
# Backend public subnets
#############################################################

output "backend_public_subnet_cidr" {
  description = "IPv4 CIDR blocks of the backend public subnets"

  value = [
    aws_subnet.backend_public_subnet01.cidr_block,
    aws_subnet.backend_public_subnet02.cidr_block,
    aws_subnet.backend_public_subnet03.cidr_block,
  ]
}

output "backend_public_subnet01_id" {
  description = "The ID of the first backend public subnet"
  value       = aws_subnet.backend_public_subnet01.id
}

output "backend_public_subnet02_id" {
  description = "The ID of the second backend public subnet"
  value       = aws_subnet.backend_public_subnet02.id
}

output "backend_public_subnet03_id" {
  description = "The ID of the third backend public subnet"
  value       = aws_subnet.backend_public_subnet03.id
}


#############################################################
# Backend private subnets
#############################################################

output "backend_private_subnet_cidr" {
  description = "IPv4 CIDR blocks of the backend private subnets"

  value = [
    aws_subnet.backend_private_subnet01.cidr_block,
    aws_subnet.backend_private_subnet02.cidr_block,
    aws_subnet.backend_private_subnet03.cidr_block,
  ]
}


output "backend_private_subnet01_id" {
  description = "The ID of the first backend private subnet"
  value       = aws_subnet.backend_private_subnet01.id
}

output "backend_private_subnet02_id" {
  description = "The ID of the second backend private subnet"
  value       = aws_subnet.backend_private_subnet02.id
}

output "backend_private_subnet03_id" {
  description = "The ID of the third backend private subnet"
  value       = aws_subnet.backend_private_subnet03.id
}   

#############################################################
# IGW and Route Table
#############################################################

output "igw_id" {
  description = "The ID of the backend Internet Gateway"
  value       = aws_internet_gateway.backend_igw.id
}

output "nat_gateway_id" {
  description = "The ID of the backend NAT Gateway"
  value       = aws_nat_gateway.backend_nat_gw.id
}


output "backend_private_rtb01_id" {
  description = "The ID of the backend private route table"
  value       = aws_route_table.backend_private_rtb01.id
}

output "backend_private_rtb02_id" {
  description = "The ID of the backend private route table"
  value       = aws_route_table.backend_private_rtb02.id
}

output "backend_private_rtb03_id" {
  description = "The ID of the backend private route table"
  value       = aws_route_table.backend_private_rtb03.id
}
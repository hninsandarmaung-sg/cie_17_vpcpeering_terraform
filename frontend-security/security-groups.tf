#############################################################
# frontend public security group
#############################################################

/* Using aws_vpc_security_group_egress_rule and aws_vpc_security_group_ingress_rule resources is the current best practice. 
Avoid using the aws_security_group_rule resource and the ingress and egress arguments of the aws_security_group resource for configuring in-line rules, 
as they struggle with managing multiple CIDR blocks, and tags and descriptions due to the historical lack of unique IDs. */

resource "aws_security_group" "fe_public_sg01" {
  name        = "${var.frontend_prefix}-public-sg01"
  description = "Security group for frontend resources"
  vpc_id      = data.terraform_remote_state.network.outputs.vpc_id

  tags = {
    Name = "${var.frontend_prefix}-public-sg01"
  }
}

# Allow SSH (Port 22) from anywhere
resource "aws_vpc_security_group_ingress_rule" "fe_public_sg01_allow_ssh" {
  security_group_id = aws_security_group.fe_public_sg01.id

  from_port   = 22
  to_port     = 22
  ip_protocol = "tcp"
  cidr_ipv4   = "0.0.0.0/0"
  description = "Allow SSH traffic from anywhere"
}

# Allow HTTPS (Port 443) from anywhere
resource "aws_vpc_security_group_ingress_rule" "fe_public_sg01_allow_https" {
  security_group_id = aws_security_group.fe_public_sg01.id

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"
  cidr_ipv4   = "0.0.0.0/0"
  description = "Allow HTTPS traffic from anywhere"
}


resource "aws_vpc_security_group_egress_rule" "fe_public_sg01_allow_all_outbound" {
  security_group_id = aws_security_group.fe_public_sg01.id

  ip_protocol = "-1" # -1 means all protocols
  cidr_ipv4   = "0.0.0.0/0"
  description = "Allow all outbound traffic"
}

#############################################################
# frontend private security group -01
#############################################################

resource "aws_security_group" "fe_private_sg01" {
  name        = "${var.frontend_prefix}-private-sg01"
  description = "Security group for frontend resources"

  vpc_id = data.terraform_remote_state.network.outputs.vpc_id

  tags = {
    Name = "${var.frontend_prefix}-private-sg01"
  }
}

# Allow SSH (Port 22) from anywhere
resource "aws_vpc_security_group_ingress_rule" "fe_private_sg01_allow_ssh" {
  security_group_id            = aws_security_group.fe_private_sg01.id
  referenced_security_group_id = aws_security_group.fe_public_sg01.id

  from_port   = 22
  to_port     = 22
  ip_protocol = "tcp"
  description = "Allow SSH traffic from anywhere"
}

# Allow HTTPS (Port 443) from anywhere
resource "aws_vpc_security_group_ingress_rule" "fe_private_sg01_allow_https" {
  security_group_id            = aws_security_group.fe_private_sg01.id
  referenced_security_group_id = aws_security_group.fe_public_sg01.id

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"

  description = "Allow HTTPS traffic from anywhere"
}


resource "aws_vpc_security_group_egress_rule" "fe_private_sg01_allow_all_outbound" {
  security_group_id = aws_security_group.fe_private_sg01.id

  ip_protocol = "-1" # -1 means all protocols
  cidr_ipv4   = "0.0.0.0/0"
  description = "Allow all outbound traffic"
}


#############################################################
# private02

resource "aws_security_group" "fe_private_sg02" {
  name        = "${var.frontend_prefix}-private-sg02"
  description = "Security group for frontend resources"
  vpc_id      = data.terraform_remote_state.network.outputs.vpc_id

  tags = {
    Name = "${var.frontend_prefix}-private-sg02"
  }
}

# Allow SSH (Port 22) from anywhere
resource "aws_vpc_security_group_ingress_rule" "fe_private_sg02_allow_ssh_from_fe_private_sg01" {
  security_group_id            = aws_security_group.fe_private_sg02.id
  referenced_security_group_id = aws_security_group.fe_private_sg01.id

  from_port   = 22
  to_port     = 22
  ip_protocol = "tcp"

  description = "Allow SSH traffic from anywhere"
}

# Allow HTTPS (Port 443) from anywhere
resource "aws_vpc_security_group_ingress_rule" "fe_private_sg02_allow_https_from_fe_private_sg01" {
  security_group_id            = aws_security_group.fe_private_sg02.id
  referenced_security_group_id = aws_security_group.fe_private_sg01.id

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"

  description = "Allow HTTPS traffic from anywhere"
}


resource "aws_vpc_security_group_ingress_rule" "fe_private_sg02_allow_ssh_from_be_private_sg02" {
  security_group_id = aws_security_group.fe_private_sg02.id
  # referenced_security_group_id = aws_security_group.be_private_sg02.id // allow Source
  # referenced_security_group_id = data.terraform_remote_state.backend_security.outputs.be_private_sg02_id
  cidr_ipv4   = "192.168.254.0/24"
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}


resource "aws_vpc_security_group_ingress_rule" "fe_private_sg02_allow_icmp_from_be_private_sg02" {
  security_group_id = aws_security_group.fe_private_sg02.id
  # referenced_security_group_id = aws_security_group.be_private_sg02.id // allow Source
  # referenced_security_group_id = data.terraform_remote_state.backend_security.outputs.be_private_sg02_id
  cidr_ipv4   = "192.168.254.0/24"
  from_port   = 8
  ip_protocol = "icmp"
  to_port     = 0
}

resource "aws_vpc_security_group_egress_rule" "fe_private_sg02_allow_ssh_to_be_private_sg02" {
  security_group_id = aws_security_group.fe_private_sg02.id
  # referenced_security_group_id = aws_security_group.be_private_sg02.id // allow Source
  # referenced_security_group_id = data.terraform_remote_state.backend_security.outputs.be_private_sg02_id
  cidr_ipv4   = "192.168.254.0/24"
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}

resource "aws_vpc_security_group_egress_rule" "fe_private_sg02_allow_icmp_to_be_private_sg02" {
  security_group_id = aws_security_group.fe_private_sg02.id
  # referenced_security_group_id = aws_security_group.be_private_sg02.id // allow Source
  # referenced_security_group_id = data.terraform_remote_state.backend_security.outputs.be_private_sg02_id
  cidr_ipv4   = "192.168.254.0/24"
  from_port   = 8
  ip_protocol = "icmp"
  to_port     = 0
}

##############################################################
# private03

resource "aws_security_group" "fe_private_sg03" {
  name = "${var.frontend_prefix}-private-sg03"

  vpc_id = data.terraform_remote_state.network.outputs.vpc_id

  tags = {
    Name = "${var.frontend_prefix}-private-sg03"
  }
}

resource "aws_vpc_security_group_ingress_rule" "fe_private_sg03_allow_ssh_from_fe_private_sg01" {
  security_group_id            = aws_security_group.fe_private_sg03.id
  referenced_security_group_id = aws_security_group.fe_private_sg01.id // allow Source
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}

resource "aws_vpc_security_group_ingress_rule" "fe_private_sg03_allow_icmp_from_fe_private_sg01" {
  security_group_id            = aws_security_group.fe_private_sg03.id
  referenced_security_group_id = aws_security_group.fe_private_sg01.id // allow Source
  from_port                    = 8
  ip_protocol                  = "icmp"
  to_port                      = 0
}

resource "aws_vpc_security_group_ingress_rule" "fe_private_sg03_allow_ssh_from_be_private_sg03" {
  security_group_id = aws_security_group.fe_private_sg03.id
  # referenced_security_group_id = aws_security_group.be_private_sg03.id // allow Source
  # referenced_security_group_id = data.terraform_remote_state.backend_security.outputs.be_private_sg03_id
  cidr_ipv4   = "192.168.255.0/24"
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}

resource "aws_vpc_security_group_ingress_rule" "fe_private_sg03_allow_icmp_from_be_private_sg03" {
  security_group_id = aws_security_group.fe_private_sg03.id
  # referenced_security_group_id = aws_security_group.be_private_sg03.id // allow Source
  # referenced_security_group_id = data.terraform_remote_state.backend_security.outputs.be_private_sg03_id
  cidr_ipv4   = "192.168.255.0/24"
  from_port   = 8
  ip_protocol = "icmp"
  to_port     = 0
}

resource "aws_vpc_security_group_egress_rule" "fe_private_sg03_allow_ssh_to_be_private_sg03" {
  security_group_id = aws_security_group.fe_private_sg03.id
  # referenced_security_group_id = aws_security_group.be_private_sg03.id
  # referenced_security_group_id = data.terraform_remote_state.backend_security.outputs.be_private_sg03_id
  cidr_ipv4   = "192.168.255.0/24"
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}

resource "aws_vpc_security_group_egress_rule" "fe_private_sg03_allow_icmp_to_be_private_sg03" {
  security_group_id = aws_security_group.fe_private_sg03.id
  # referenced_security_group_id = aws_security_group.be_private_sg03.id
  # referenced_security_group_id = data.terraform_remote_state.backend_security.outputs.be_private_sg03_id
  cidr_ipv4   = "192.168.255.0/24"
  from_port   = 8
  ip_protocol = "icmp"
  to_port     = 0
}
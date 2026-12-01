#############################################################
# Backend  Variables
#############################################################
variable "region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "ap-southeast-1"
}

variable "aws_profile" {
  description = "The AWS profile to use for authentication"
  type        = string
  default     = "master-console-admin"
}
#############################################################
# Backend VPC
#############################################################
variable "backend_vpc_address_space" {
  description = "The address space for the backend VPC"
  type        = string
  default     = "192.168.0.0/16"
}

variable "backend_prefix" {
  description = "The prefix for the backend resources"
  type        = string
  default     = "backend"
}

variable "backend_environment" {
  description = "The environment for the backend resources"
  type        = string
  default     = "dev"
}

variable "backend_public_subnet_cidr" {
  description = "The CIDR block for the backend public subnets."
  default     = ["192.168.1.0/24", "192.168.2.0/24", "192.168.3.0/24"]
}

variable "backend_private_subnet_cidr" {
  description = "The CIDR block for the backend private subnets."
  default     = ["192.168.253.0/24", "192.168.254.0/24", "192.168.255.0/24"]
}
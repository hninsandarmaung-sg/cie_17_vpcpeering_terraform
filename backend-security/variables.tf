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

variable "backend_prefix" {
  description = "The prefix for the backend resources."
  default     = "backend"
}
variable "region" {
  description = "The region where the resources are created."
  default     = "ap-southeast-1"
}


variable "aws_profile" {
  description = "The AWS profile to use for authentication"
  type        = string
  default     = "master-console-admin"
}

variable "frontend_prefix" {
  description = "The prefix for the frontend resources."
  default     = "frontend"
}


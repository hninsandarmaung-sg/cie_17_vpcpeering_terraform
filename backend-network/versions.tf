terraform {
  required_version = "~>1.17.2"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.74.0"
    }
  }

  #   # Connect to HCP Terraform Cloud Org and Workspace
  #   cloud {
  #     organization = "hsdm-vcs-org"

  #     workspaces {
  #       name = "backend-network-ws"
  #     }
  #   }
}
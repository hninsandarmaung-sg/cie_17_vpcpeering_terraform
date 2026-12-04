# Read state from the HCP Terraform remote workspace instead of a local file path
data "terraform_remote_state" "network" {

  # local configuration for reading state from the local backend-security folder    
  backend = "local"
  config = {
    path = "${path.module}/../frontend-network/terraform.tfstate"
  }


  # Remote Configuration for Terraform Cloud (HCP) backend
  # backend = "remote"
  #   config = {
  #     organization = "hsdm-vcs-org"
  #     workspaces = {
  #       name = "frontend-network-ws"
  #     }
  #   }
}


# Read state from the HCP Terraform remote workspace instead of a local file path
data "terraform_remote_state" "frontend_security" {
  backend = "local"

  config = {
    path = "${path.module}/../frontend-security/terraform.tfstate"
  }

  #backend = "remote"
  #   config = {
  #     organization = "hsdm-vcs-org"
  #     workspaces = {
  #       name = "frontend-security-ws"
  #     }
  #   }
}

# Read state from the HCP Terraform remote workspace instead of a local file path
data "terraform_remote_state" "network" {
  backend = "local"

  config = {
    path = "${path.module}/../backend-network/terraform.tfstate"
  }



  #     backend = "remote"
  #   config = {
  #     organization = "hsdm-vcs-org"
  #     workspaces = {
  #       name = "backend-network-ws"
  #     }
  #   }
}
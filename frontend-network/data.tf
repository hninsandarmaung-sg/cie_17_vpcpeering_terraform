data "terraform_remote_state" "backend-network" {
  # local configuration for reading state from the local backend-network folder
  # backend = "local"

  # config = {
  #   path = "${path.module}/../backend-network/terraform.tfstate"
  # }

  # Remote Configuration for Terraform Cloud (HCP) backend
   backend = "remote"

  config = {
     organization = "hsdm-vcs-org"

        workspaces = {
          name = "backend-network-ws"
        }
    }
}
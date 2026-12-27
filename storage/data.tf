data "terraform_remote_state" "core" {
  backend = "oci"

  config = merge(local.backend, {
    key = "core/terraform.tfstate"
  })
}

data "terraform_remote_state" "networking" {
  backend = "oci"

  config = merge(local.backend, {
    key = "networking/terraform.tfstate"
  })
}

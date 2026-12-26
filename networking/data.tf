data "terraform_remote_state" "core" {
  backend = "oci"

  config = merge(local.backend, {
    key = "core/terraform.tfstate"
  })
}

data "oci_core_cpe_device_shapes" "main" {}
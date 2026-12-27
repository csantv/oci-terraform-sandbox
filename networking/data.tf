data "terraform_remote_state" "core" {
  backend = "oci"

  config = merge(local.backend, {
    key = "core/terraform.tfstate"
  })
}

data "oci_core_cpe_device_shapes" "main" {
  filter {
    name   = "cpe_device_info.vendor"
    values = ["Libreswan"]
  }
}

data "oci_core_ipsec_connection_tunnels" "main" {
  for_each = oci_core_ipsec.main
  ipsec_id = each.value.id
}

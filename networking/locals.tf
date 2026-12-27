locals {
  core = data.terraform_remote_state.core.outputs

  libreswan_cpe_shape_id = one(data.oci_core_cpe_device_shapes.main.cpe_device_shapes).cpe_device_shape_id
}

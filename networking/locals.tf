locals {
  core = data.terraform_remote_state.core.outputs

  libreswan_cpe_shape_id = one([
    for shape in data.oci_core_cpe_device_shapes.main.cpe_device_shapes :
    shape.cpe_device_shape_id
    if shape.cpe_device_info[0]["vendor"] == "Libreswan"
  ])
}
resource "oci_core_cpe" "main" {
  for_each = var.on_premise_hosts

  compartment_id      = oci_identity_compartment.main.id
  ip_address          = each.value["public_ip"]
  cpe_device_shape_id = local.libreswan_cpe_shape_id
  display_name        = each.key
  is_private          = false
}

resource "oci_core_ipsec" "main" {
  for_each = oci_core_cpe.main

  compartment_id = oci_identity_compartment.main.id
  cpe_id         = each.value.id
  drg_id         = oci_core_drg.main.id
  static_routes  = ["${var.on_premise_hosts[each.key]["private_ip"]}/32"]
  display_name   = each.value.display_name
}

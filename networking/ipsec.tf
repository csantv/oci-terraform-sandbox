resource "oci_core_ipsec" "main" {
  for_each = oci_core_cpe.main

  compartment_id = oci_identity_compartment.main.id
  cpe_id         = each.value.id
  drg_id         = oci_core_drg.main.id
  static_routes  = ["${var.on_premise_hosts[each.key]["private_ip"]}/32"]
  display_name   = each.value.display_name
}

resource "oci_core_ipsec_connection_tunnel_management" "first" {
  for_each = oci_core_ipsec.main

  ipsec_id            = each.value.id
  tunnel_id           = data.oci_core_ipsec_connection_tunnels.main[each.key].ip_sec_connection_tunnels[0]["id"]
  routing             = "STATIC"
  ike_version         = "V2"
  oracle_can_initiate = "RESPONDER_ONLY"
  display_name        = "${each.key}-first"
}

resource "oci_core_ipsec_connection_tunnel_management" "second" {
  for_each = oci_core_ipsec.main

  ipsec_id            = each.value.id
  tunnel_id           = data.oci_core_ipsec_connection_tunnels.main[each.key].ip_sec_connection_tunnels[1]["id"]
  routing             = "STATIC"
  ike_version         = "V2"
  oracle_can_initiate = "RESPONDER_ONLY"
  display_name        = "${each.key}-second"
}

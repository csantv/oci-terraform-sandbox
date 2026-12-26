resource "oci_identity_compartment" "main" {
  description    = "Networking"
  name           = "Networking"
  compartment_id = local.core["compartments"]["production"]
  defined_tags   = local.tags
}
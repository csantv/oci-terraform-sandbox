resource "oci_identity_compartment" "main" {
  description    = "Storage"
  name           = "Storage"
  compartment_id = local.core["compartments"]["production"]
  defined_tags   = local.tags
}

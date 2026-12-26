resource "oci_core_drg" "main" {
  compartment_id = oci_identity_compartment.main.id
  display_name   = "networking-hub"
}

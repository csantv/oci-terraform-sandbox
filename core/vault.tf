resource "oci_kms_vault" "main" {
  compartment_id = oci_identity_compartment.production.id
  display_name   = "Main"
  vault_type     = "DEFAULT"
  defined_tags   = local.tags
}

resource "oci_kms_key" "main" {
  compartment_id      = oci_identity_compartment.production.id
  display_name        = "Main"
  management_endpoint = oci_kms_vault.main.management_endpoint
  protection_mode     = "HSM"
  defined_tags        = local.tags

  key_shape {
    algorithm = "AES"
    length    = 32
  }
}

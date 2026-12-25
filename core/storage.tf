resource "oci_objectstorage_bucket" "main" {
  compartment_id = oci_identity_compartment.terraform.id
  name           = "terraform-states"
  namespace      = local.os_ns
  access_type    = "NoPublicAccess"
  bucket_scope   = "NAMESPACE"
  versioning     = "Enabled"

  defined_tags = local.tags
}

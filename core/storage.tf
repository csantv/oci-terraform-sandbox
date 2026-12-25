resource "oci_objectstorage_bucket" "main" {
  compartment_id = oci_identity_compartment.terraform.id
  name           = "terraform-states"
  namespace      = var.os_namespace
  access_type    = "NoPublicAccess"
  bucket_scope   = "NAMESPACE"
  versioning     = "Enabled"
}

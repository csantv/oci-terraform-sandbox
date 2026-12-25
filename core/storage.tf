resource "oci_objectstorage_bucket" "terraform" {
  compartment_id = oci_identity_compartment.terraform.id
  name           = "terraform-states"
  namespace      = local.os_ns
  access_type    = "NoPublicAccess"
  bucket_scope   = "NAMESPACE"
  versioning     = "Enabled"
  defined_tags   = local.tags
}

resource "oci_objectstorage_object_lifecycle_policy" "terraform" {
  bucket    = oci_objectstorage_bucket.terraform.name
  namespace = local.os_ns

  rules {
    action      = "DELETE"
    is_enabled  = true
    name        = "tfstate-lifecycle-rule"
    time_amount = "7"
    time_unit   = "DAYS"
    target      = "previous-object-versions"
    object_name_filter {
      inclusion_patterns = ["*.tfstate"]
    }
  }

  rules {
    action      = "DELETE"
    is_enabled  = true
    name        = "lock-lifecycle-rule"
    time_amount = "1"
    time_unit   = "DAYS"
    target      = "previous-object-versions"
    object_name_filter {
      inclusion_patterns = ["*.lock"]
    }
  }
}

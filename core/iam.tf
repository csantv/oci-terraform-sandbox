resource "oci_identity_policy" "os_lifecycle" {
  compartment_id = var.tenancy_id
  description    = "ObjectStorageLifecycle"
  name           = "ObjectStorageLifecycle"
  defined_tags   = local.tags
  statements = [
    "Allow service objectstorage-${local.backend["region"]} to manage object-family in tenancy"
  ]
}
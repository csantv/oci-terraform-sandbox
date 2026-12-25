resource "oci_identity_tag_namespace" "gov" {
  compartment_id = var.tenancy_id
  name           = "Governance"
  description    = "Common tags for resource governance, management, and cost allocation"
  defined_tags   = local.tags
}

resource "oci_identity_tag" "managed_by" {
  description      = "Identifies whether the resource is managed manually or through automation"
  name             = "ManagedBy"
  tag_namespace_id = oci_identity_tag_namespace.gov.id
  is_cost_tracking = false
  is_retired       = false
  defined_tags     = local.tags

  validator {
    validator_type = "ENUM"
    values         = ["Manual", "Terraform"]
  }
}

resource "oci_identity_tag" "project" {
  description      = "Identifies the project associated with the resource for cost allocation and reporting"
  name             = "Project"
  tag_namespace_id = oci_identity_tag_namespace.gov.id
  is_cost_tracking = true
  is_retired       = false
  defined_tags     = local.tags
}

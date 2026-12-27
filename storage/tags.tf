resource "oci_identity_tag_default" "managed_by" {
  compartment_id    = oci_identity_compartment.main.id
  tag_definition_id = local.core["tags"]["governance"]["managed_by"]
  value             = local.tags["Governance.ManagedBy"]
}

resource "oci_identity_tag_default" "project" {
  compartment_id    = oci_identity_compartment.main.id
  tag_definition_id = local.core["tags"]["governance"]["project"]
  value             = local.tags["Governance.Project"]
}

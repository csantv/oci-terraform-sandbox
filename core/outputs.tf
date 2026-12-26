output "tenancy_id" {
  value = var.tenancy_id
}

output "compartments" {
  value = {
    production = oci_identity_compartment.production.id
    sandbox    = oci_identity_compartment.sandbox.id
  }
}

output "tags" {
  value = {
    governance = {
      managed_by = oci_identity_tag.managed_by.id
      project    = oci_identity_tag.project.id
    }
  }
}
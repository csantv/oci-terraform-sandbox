output "os_ns" {
  description = "Object storage namespace"
  value       = var.os_namespace
}

output "tenancy_id" {
  value = var.tenancy_id
}

output "compartments" {
  value = {
    production = oci_identity_compartment.production.id
    sandbox    = oci_identity_compartment.sandbox.id
  }
}

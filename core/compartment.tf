resource "oci_identity_compartment" "terraform" {
  compartment_id = var.tenancy_id
  description    = "Terraform"
  name           = "Terraform"
}

resource "oci_identity_compartment" "production" {
  compartment_id = var.tenancy_id
  description    = "Production"
  name           = "Production"
}

resource "oci_identity_compartment" "sandbox" {
  compartment_id = var.tenancy_id
  description    = "Sandbox"
  name           = "Sandbox"
}

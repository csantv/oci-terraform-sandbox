resource "oci_file_storage_mount_target" "main" {
  availability_domain = local.core["ads"]["ad1"]
  compartment_id      = oci_identity_compartment.main.id
  subnet_id           = oci_core_subnet.main.id
  display_name        = "Kubernetes AD-1"
}

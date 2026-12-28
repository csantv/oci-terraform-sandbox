resource "oci_file_storage_mount_target" "main" {
  availability_domain = local.fs_ad
  compartment_id      = oci_identity_compartment.main.id
  subnet_id           = oci_core_subnet.main.id
  display_name        = "Kubernetes AD-1"
}

resource "oci_file_storage_file_system" "k8s" {
  availability_domain = local.fs_ad
  compartment_id      = oci_identity_compartment.main.id
  display_name        = "Kubernetes Storage"
}

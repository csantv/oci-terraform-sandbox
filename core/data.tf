data "oci_identity_availability_domain" "main" {
  for_each = {
    ad1 = 1
    ad2 = 2
    ad3 = 3
  }

  compartment_id = var.tenancy_id
  ad_number      = each.value
}

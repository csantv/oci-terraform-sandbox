locals {
  backend = jsondecode(file("${path.root}/../oci.tfbackend.json"))
  #os_ns   = local.backend["namespace"]

  tags = {
    "Governance.ManagedBy" = "Terraform"
    "Governance.Project"   = "Networking"
  }
}

provider "oci" {
  region              = local.backend["region"]
  auth                = local.backend["auth"]
  config_file_profile = local.backend["config_file_profile"]

  ignore_defined_tags = [
    "Oracle-Tags.CreatedBy",
    "Oracle-Tags.CreatedOn"
  ]
}
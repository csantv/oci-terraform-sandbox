locals {
  backend = jsondecode(file("${path.root}/../oci.tfbackend.json"))
  os_ns   = local.backend["namespace"]
}

provider "oci" {
  region              = local.backend["region"]
  auth                = local.backend["auth"]
  config_file_profile = local.backend["config_file_profile"]
}
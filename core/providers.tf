locals {
  backend = jsondecode(file("${path.root}/../oci.tfbackend.json"))
}

provider "oci" {
  region              = local.backend["region"]
  auth                = local.backend["auth"]
  config_file_profile = local.backend["config_file_profile"]
}
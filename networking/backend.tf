# terraform init -backend-config=../oci.tfbackend.json
terraform {
  backend "oci" {
    key = "networking/terraform.tfstate"
  }
}

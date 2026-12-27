# terraform init -backend-config=../oci.tfbackend.json
terraform {
  backend "oci" {
    key = "storage/terraform.tfstate"
  }
}

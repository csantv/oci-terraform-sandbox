# tfoci init -backend-config=../oci.tfbackend.json
terraform {
  backend "oci" {
    key = "core/terraform.tfstate"
    #bucket              = ""
    #namespace           = ""
    #region              = ""
    #auth                = ""
    #config_file_profile = ""
  }
}

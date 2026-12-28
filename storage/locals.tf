locals {
  core  = data.terraform_remote_state.core.outputs
  net   = data.terraform_remote_state.networking.outputs
  fs_ad = local.core["ads"]["ad1"]
}

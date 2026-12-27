locals {
  offline = contains(["init", "validate", "fmt", "providers"], get_terraform_command())
}

dependency "openbao" {
  config_path  = "${dirname(find_in_parent_folders("root.hcl"))}/platform/openbao"
  skip_outputs = local.offline
}

inputs = {
  applications_mount_path      = local.offline ? null : dependency.openbao.outputs.applications_mount_path
  kubernetes_auth_backend_path = local.offline ? null : dependency.openbao.outputs.kubernetes_auth_backend_path
}

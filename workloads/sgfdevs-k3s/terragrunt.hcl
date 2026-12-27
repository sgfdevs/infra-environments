include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "identity" {
  path = "${get_repo_root()}/workloads/identity.hcl"
}

locals {
  k3s = read_terragrunt_config(find_in_parent_folders("sgfdevs-k3s.hcl")).locals
}

inputs = {
  k3s_tunnel_name         = local.k3s.tunnel_name
  ssm_key_prefix          = local.k3s.ssm_key_prefix
  dex_client_secret_paths = local.k3s.dex_client_secret_paths
}

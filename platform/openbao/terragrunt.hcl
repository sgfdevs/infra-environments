include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "openbao" {
  path = find_in_parent_folders("openbao.hcl")
}

locals {
  k3s = read_terragrunt_config("${get_repo_root()}/workloads/sgfdevs-k3s.hcl").locals
}

inputs = {
  dex_openbao_secret_path = local.k3s.dex_client_secret_paths.openbao
}

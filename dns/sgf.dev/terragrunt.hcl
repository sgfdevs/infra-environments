include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "dns" {
  path = find_in_parent_folders("dns.hcl")
}

include "mxroute" {
  path = find_in_parent_folders("mxroute.hcl")
}

include "edge" {
  path = find_in_parent_folders("public-edge.hcl")
}

locals {
  k3s = read_terragrunt_config("${get_repo_root()}/workloads/sgfdevs-k3s.hcl").locals
}

inputs = {
  k3s_tunnel_name = local.k3s.tunnel_name
}

include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "dns" {
  path = find_in_parent_folders("dns.hcl")
}

inputs = {
  public_edge_target = "public-edge.levizitting.com"
}

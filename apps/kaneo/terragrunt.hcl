include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "app" {
  path = find_in_parent_folders("app.hcl")
}

include "zitadel" {
  path = "${get_repo_root()}/platform/zitadel.hcl"
}

include "ses" {
  path = "${get_repo_root()}/platform/ses.hcl"
}

include "identity" {
  path = "${get_repo_root()}/workloads/identity.hcl"
}

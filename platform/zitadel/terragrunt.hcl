include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "zitadel" {
  path = "${get_repo_root()}/platform/zitadel.hcl"
}

include "ses" {
  path = "${get_repo_root()}/platform/ses.hcl"
}

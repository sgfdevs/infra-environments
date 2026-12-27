include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "app" {
  path = find_in_parent_folders("app.hcl")
}

include "ses" {
  path = "${get_repo_root()}/platform/ses.hcl"
}

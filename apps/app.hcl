locals {
  openbao = read_terragrunt_config("${get_repo_root()}/platform/openbao.hcl").inputs
}

inputs = local.openbao

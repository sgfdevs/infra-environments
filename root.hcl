terraform_binary = "tofu"

locals {
  state_kms_key_arn     = null
  plaintext_state_units = []
  unit                  = path_relative_to_include()
  migrating_state       = contains(local.plaintext_state_units, local.unit)
}

remote_state {
  backend                         = "s3"
  disable_dependency_optimization = local.state_kms_key_arn != null

  config = {
    bucket         = "sgfdevs-infra-tf-state"
    key            = "environments/${path_relative_to_include()}/terraform.tfstate"
    region         = "us-east-2"
    dynamodb_table = "sgfdevs-infra-tflock"
    encrypt        = true
  }
}

exclude {
  if      = true
  actions = ["apply", "destroy"]
  no_run  = true
}

generate "state_encryption" {
  path        = "state-encryption.generated.tf"
  if_exists   = "overwrite_terragrunt"
  disable     = local.state_kms_key_arn == null
  if_disabled = "remove_terragrunt"

  contents = <<-EOF
    terraform {
      encryption {
        key_provider "aws_kms" "state" {
          kms_key_id = ${jsonencode(local.state_kms_key_arn)}
          region     = "us-east-2"
          key_spec   = "AES_256"
          encryption_context = {
            Repository = "sgfdevs/infra-environments"
            Unit       = ${jsonencode(local.unit)}
          }
        }

        method "aes_gcm" "state" {
          keys = key_provider.aws_kms.state
        }

        %{if local.migrating_state}
        method "unencrypted" "migration" {}
        %{endif}

        state {
          method = method.aes_gcm.state
          %{if local.migrating_state}
          fallback {
            method = method.unencrypted.migration
          }
          %{else}
          enforced = true
          %{endif}
        }

        plan {
          method   = method.aes_gcm.state
          enforced = true
        }
      }
    }
  EOF
}

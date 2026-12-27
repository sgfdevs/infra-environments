variable "aws_profile" {
  type    = string
  default = null
}

provider "aws" {
  profile = var.aws_profile
  region  = var.aws_region
}

provider "vault" {
  address = "https://${var.openbao_host}"
  token   = var.openbao_token
}

provider "zitadel" {
  domain           = var.zitadel_domain
  jwt_profile_json = var.zitadel_jwt_profile_json
}

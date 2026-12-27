variable "aws_region" {
  description = "AWS region for SSM parameters"
  type        = string
  default     = "us-east-2"
}

variable "zitadel_domain" {
  description = "ZITADEL API hostname"
  type        = string
}

variable "zitadel_jwt_profile_json" {
  description = "ZITADEL machine user JWT profile"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "ses_sender" {
  type = object({
    path        = string
    policy_name = string
  })
}

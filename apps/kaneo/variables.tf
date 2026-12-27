variable "aws_region" {
  description = "AWS region for SSM parameters"
  type        = string
  default     = "us-east-2"
}

variable "openbao_host" {
  description = "OpenBao API hostname"
  type        = string
}

variable "openbao_token" {
  description = "OpenBao authentication token"
  type        = string
  sensitive   = true
  ephemeral   = true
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

variable "applications_mount_path" {
  description = "Path of the shared OpenBao application secrets mount"
  type        = string
}

variable "kubernetes_auth_backend_path" {
  description = "Path of the shared OpenBao Kubernetes auth backend"
  type        = string
}

variable "ses_sender" {
  type = object({
    path        = string
    policy_name = string
  })
}

variable "k3s_identity" {
  type = object({
    oidc_issuer      = string
    role_path        = string
    s3_boundary_name = string
  })
}

variable "applications_mount_path" {
  type = string
}

variable "kubernetes_auth_backend_path" {
  type = string
}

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

variable "dex_openbao_secret_path" {
  type = string
}

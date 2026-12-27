variable "proxmox_endpoint" {
  description = "Proxmox API endpoint URL (for example https://x86-node-01:8006/)"
  type        = string
}

variable "proxmox_api_token" {
  description = "Proxmox API token in form user@realm!token=secret"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "aws_region" {
  description = "AWS region for SSM parameters"
  type        = string
  default     = "us-east-2"
}

variable "cloudflare_sgfdevs_api_token" {
  description = "Cloudflare API token with tunnel management permissions for the SGF Devs account"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "cloudflare_opensgf_api_token" {
  description = "Cloudflare API token with tunnel management permissions for the OpenSGF account"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "b2_application_key_id" {
  description = "Backblaze B2 application key ID for Terraform bucket management"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "b2_application_key" {
  description = "Backblaze B2 application key for Terraform bucket management"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "k3s_tunnel_name" {
  type = string
}

variable "ssm_key_prefix" {
  type = string
}

variable "dex_client_secret_paths" {
  type = map(string)
}

variable "k3s_identity" {
  type = object({
    oidc_issuer = string
    role_path   = string
  })
}

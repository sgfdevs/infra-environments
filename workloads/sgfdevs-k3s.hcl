locals {
  tunnel_name    = "sgfdevs-infra-k8s-apps"
  ssm_key_prefix = "/vm-workloads/sgfdevs/infra-vm-workloads"

  dex_client_secret_paths = {
    for client in ["argocd", "grafana", "oauth2-proxy", "openbao", "glitchtip"] :
    client => "${local.ssm_key_prefix}/dex-${client}-client-secret"
  }
}

inputs = {
  k3s_identity = {
    oidc_issuer      = "k8s-oidc.sgf.dev"
    role_path        = "/sgfdevs-k3s/"
    s3_boundary_name = "SGFDevsK3sApplicationS3WorkloadBoundary"
  }
}

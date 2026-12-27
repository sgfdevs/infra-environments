# Springfield Devs K3s

OpenTofu provisions three VMs, their data disks, backup storage, SSH and Git
deploy keys, Cloudflare tunnels and SSM parameters. See the
[migration warning](../../README.md). Run Ansible separately. Keep the addresses,
CPU groups and disk interfaces in `ansible/inventory.yml` aligned with the VMs.

## Operational order

- The AWS OIDC provider and permissions boundaries must exist before the workload roles.
- The VMs and SSM parameters must exist before cluster bootstrap.
- Deploy the matching connector from `sgfdevs/infra-k8s-apps` before routing any DNS records to a tunnel target.
- Apply DNS changes from the repository that owns each Cloudflare account only after its connector is healthy.
- Replace `CHANGEME` in `sgfdevs/infra-k8s-apps/src/k8s/platform/dex.yaml` with the GitHub OAuth App client ID before bootstrapping the platform.
- Add the `git_deploy_public_key` output as a read-only deploy key in [`sgfdevs/infra-k8s-apps`](https://github.com/sgfdevs/infra-k8s-apps).
- After the first apply, manually replace the write-only `CHANGEME` value in `/vm-workloads/sgfdevs/infra-vm-workloads/dex-github-oauth-client-secret` with the Dex GitHub OAuth App client secret. Do not increment `value_wo_version` unless intentionally replacing the manual value.
- Replace `CHANGEME` in `/vm-workloads/sgfdevs/infra-vm-workloads/backups/{b2-account-id,b2-account-key}` with credentials scoped only to `sgfdevs-on-prem-k3s-backups`.
- Run `cluster-bootstrap.yml` for a complete rebuild, or `argocd-bootstrap.yml` to reconcile only Argo CD bootstrap resources.

## Operating constraints
- Generated OpenBao, Dex client, OAuth2 Proxy cookie, SeaweedFS, and backup secrets use `prevent_destroy`. A full destroy is intentionally blocked until an operator explicitly removes those lifecycle guards after preserving or accepting loss of the values.
- Reconcile the DNS records and the LZ public edge before expecting public ingress or HTTP-01 certificates to become ready.

# Springfield Devs environments

**State migration is pending.** The original repositories remain authoritative.
Do not apply this checkout. Terragrunt blocks apply and destroy in `root.hcl`.
Each unit targets a new S3 key at `environments/<unit>/terraform.tfstate`.
Plans can propose creating existing resources or fail on missing dependency
outputs. The root `.envrc` selects OpenTofu and does not load credentials.

| Path | Scope | Source |
| --- | --- | --- |
| `dns/` | One unit per Cloudflare zone | [infra-dns](https://github.com/sgfdevs/infra-dns) |
| `workloads/sgfdevs-k3s/` | Proxmox VMs, backup storage, workload roles and tunnels | [infra-vm-workloads](https://github.com/sgfdevs/infra-vm-workloads) |
| `platform/` | OpenBao and ZITADEL | [infra-app-config](https://github.com/sgfdevs/infra-app-config) |
| `apps/` | Application secrets, policies, identities and storage | [infra-app-config](https://github.com/sgfdevs/infra-app-config) |

`apps/sgf-dev` and `apps/methodconf` each have separate `production` and
`staging` units. Terragrunt combines each unit's secrets configuration with
the app's `shared/` source. The shared directory has no state of its own.
Applications consume the mount and authentication paths from `platform/openbao`.
Services must be reachable before reconciliation. Preserve existing secret
rotation versions during migration.

## Validate from the repository root

Use the pinned OpenTofu and Terragrunt versions. Initialization downloads
providers and modules but does not access the state backend.

```sh
terragrunt list --as plan
terragrunt dag graph
terragrunt hcl fmt --check
terragrunt hcl validate
tofu fmt -recursive -check
terragrunt run --all -- init -backend=false -lockfile=readonly
terragrunt run --all --no-auto-init -- validate
```

Ansible runs separately with its own inventory. Kubernetes manifests remain in
[infra-k8s-apps](https://github.com/sgfdevs/infra-k8s-apps).

```sh
ANSIBLE_CONFIG=workloads/sgfdevs-k3s/ansible/ansible.cfg ansible-inventory --graph
```

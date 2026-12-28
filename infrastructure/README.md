# `custos-arcae-control-viavitae` — tenant Terraform root

Terraform root for the **`vv`** tenant's Proxmox guests. Data class:
**GDPR standard**. Authorised by ADR-0014 in the hub repository
(`custos-arcae-control`), which lifts only the *timing* of the ADR-0011 §4
deferral; the placement and control rules of ADR-0011 §1–§3 still apply.

## Status: scaffold / plan-and-validate only

This root is **not** an operating control plane.

- Ansible in the hub remains authoritative for every guest that exists today
  (ADR-0014 §4). Adopting a live guest is a per-guest `import` under its own
  change plan.
- No remote state backend is configured. Until an encrypted, isolated backend
  with locking exists (ADR-0011 open question #1), `terraform apply` is
  **prohibited** for this root.
- No Proxmox API token, realm user or pool is created here; token creation is
  itself a state-mutating change plan.

CI runs `terraform fmt -check`, `init -backend=false`, `validate` and `tflint`
only. `terraform plan` needs real credentials and a backend, so it stays a
manual, change-plan-gated step and is never claimed by CI.

## Layout

```
infrastructure/
  versions.tf         terraform >= 1.5, bpg/proxmox pinned = 0.127.0
  providers.tf        api_token composed from a non-secret ID + injected secret
  variables.tf  main.tf  outputs.tf  .tflint.hcl  README.md
  modules/
    proxmox_baseline/ golden iso + vztmpl download (per tenant)
    proxmox_vm/       VM cloned from the tenant golden template
    proxmox_lxc/      unprivileged container from the tenant vztmpl
  examples/           illustrative, never applied
```

`terraform.tfvars` holds tenant values (pool, node) and is **gitignored** — it is
not committed. The HCL under `infrastructure/` is intentionally byte-identical
across the three tenant spokes so a defect is fixed once; only the ignored
tfvars, `CODEOWNERS` and this README differ. The shared `tfstate-backend` module
will live in `custos-arcae-shared` (ADR-0011 Appendix A.1) and is out of scope
here.

## Tenant values

| | |
| --- | --- |
| Tenant code | `vv` |
| Proxmox pool | `pool/viavitae` |
| Home node | `TODO(platform-leads)` — never invented (AGENTS §1.5) |
| Golden template VMID / file ids | `TODO(platform-leads)` from the ratified register |

## Verifying locally

```bash
cd infrastructure
terraform init -backend=false
terraform fmt -check -recursive
terraform validate
tflint --recursive
```

## Isolation

Guests of other tenants must never be declared in this repository, and this
tenant's state must never be reachable from another spoke. Cross-tenant edits
are blocked by repo boundary plus per-spoke `CODEOWNERS`, not by convention.

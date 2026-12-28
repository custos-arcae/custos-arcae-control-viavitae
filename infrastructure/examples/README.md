# Examples

Illustrative snippets. Only `vm.tf` and `lxc.tf` live here as parseable HCL; they
are **not** part of the validated root and must never be applied.

- `vm.tf` — one VM cloned from a tenant golden template.
- `lxc.tf` — one LXC created from a tenant vztmpl.

Values marked `TODO(...)` are owner-supplied from IPAM/the ratified template
register. They are deliberately not invented (AGENTS §1.5), and the file remains
un-appliable until a human fills them in under a change plan.

## Adopting an existing image (import)

An image that already exists on the node is *adopted* rather than re-downloaded.
This is written as a snippet on purpose: an `import` block targets the root
module's resource, so it cannot stand alone in this directory. Running it mutates
state and needs its own per-guest change plan (ADR-0014 §4).

```hcl
# infrastructure/main.tf (root), temporarily, then `terraform plan -refresh-only`
import {
  to = module.baseline.proxmox_download_file.lxc_template[0]
  id = "local:vztmpl/TODO-existing-template.tar.zst"
}
```

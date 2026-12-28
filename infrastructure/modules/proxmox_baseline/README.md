# Proxmox baseline module

Downloads the per-tenant golden VM image (iso) and LXC template (vztmpl) so no guest is cloned from a cross-tenant source (ADR-0013 §5).

Inputs are declared in `variables.tf`, outputs in `outputs.tf`. The Proxmox
API token secret is **never** a module input — it is provided to the provider in
the root from the environment / secret store (ADR-0014 §3.3).

> This module is validated only (`terraform validate`). It must not be applied
> until the tenant has an encrypted remote state backend + lock (ADR-0014 §3.1).

# Proxmox VM module

Clones this tenant's hardened golden VM template into a disposable guest with cloud-init, guest agent, static/dhcp networking, firewall-on and pool scoping.

Inputs are declared in `variables.tf`, outputs in `outputs.tf`. The Proxmox
API token secret is **never** a module input — it is provided to the provider in
the root from the environment / secret store (ADR-0014 §3.3).

> This module is validated only (`terraform validate`). It must not be applied
> until the tenant has an encrypted remote state backend + lock (ADR-0014 §3.1).

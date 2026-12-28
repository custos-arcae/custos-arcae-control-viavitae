terraform {
  # Reusable modules declare the provider SOURCE and only a lower bound; the root
  # module holds the exact pin (ADR-0014 §3.5), so the resolved intersection is
  # still exactly 0.127.0. Without the source mapping Terraform falls back to
  # registry.terraform.io/hashicorp/proxmox, which does not exist.
  required_version = ">= 1.5.0"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = ">= 0.127.0"
    }
  }
}

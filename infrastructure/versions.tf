terraform {
  # ADR-0014 §3.5: exact pins, no floating "latest". Backend intentionally
  # omitted — remote encrypted state is ADR-0011 open question #1 and must be
  # wired (with locking) before any apply. Until then this root is plan/validate
  # only (ADR-0014 §1, §3.1).
  required_version = ">= 1.5.0"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.127.0"
    }
  }
}

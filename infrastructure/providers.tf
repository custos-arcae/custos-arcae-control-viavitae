# Per-tenant Proxmox identity (ADR-0011 §B.3): one realm user -> one API token ->
# one minimal role scoped to this tenant's pool. Never root@pam.
#
# bpg/proxmox takes the token as a single sensitive "user@realm!tokenid=secret"
# string, so it is composed here from a non-secret ID and an injected secret.
# Only the ID/endpoint appear in Git; the secret comes from the environment
# (TF_VAR_proxmox_api_token_secret) or the secret store at plan time
# (AGENTS §1.1, ADR-0014 §3.3).
provider "proxmox" {
  endpoint  = var.proxmox_api_endpoint
  api_token = "${var.proxmox_api_token_id}=${var.proxmox_api_token_secret}"

  # TLS verification stays on. This provider exposes no ca_path override --
  # only `insecure` and `min_tls` -- so a private-CA endpoint needs the trust
  # store configured on the runner, not a config flag. TODO(platform-leads):
  # record how the node certificate is trusted before any apply.
  insecure = var.proxmox_tls_insecure
  min_tls  = "1.3"
}

terraform {
  # examples/ is illustrative, never applied. Declared so `tflint --recursive`
  # and `terraform fmt -recursive` treat it as the module directory it is.
  required_version = ">= 1.5.0"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = ">= 0.127.0"
    }
  }
}

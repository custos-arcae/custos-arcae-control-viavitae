module "cache01" {
  source = "../modules/proxmox_lxc"

  node_name        = "TODO(node)"
  hostname         = "vv-cache01"
  pool_id          = "pool/viavitae"
  datastore_id     = "local"
  template_file_id = "local:vztmpl/TODO/ubuntu-24.04.tar.zst"
  bridge           = "vmbr1"
  ip               = "TODO/IPAM/24"
  gateway          = "TODO(gw)"
}

module "billing01" {
  source = "../modules/proxmox_vm"

  node_name      = "TODO(node)"
  name           = "vv-billing01"
  pool_id        = "pool/viavitae"
  datastore_id   = "vmdata"
  template_vm_id = 9100 # TODO(platform-leads): ratified tenant template VMID
  bridge         = "vmbr1"
  ip             = "TODO/IPAM/24"
  gateway        = "TODO(gw)"
  ssh_keys       = ["TODO(owner-keyref)"] # public key material by reference only
}

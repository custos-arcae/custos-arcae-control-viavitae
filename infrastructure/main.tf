# This root composes the three modules and doubles as the reference example.
# It is validated by CI (terraform validate) but MUST NOT be applied until a
# per-tenant encrypted remote backend + lock exists (ADR-0014 §3.1).

module "baseline" {
  source = "./modules/proxmox_baseline"

  node_name              = var.default_node
  datastore_id           = var.datastore_id
  vm_image_url           = var.vm_image_url
  vm_image_file_name     = var.vm_image_file_name
  lxc_template_url       = var.lxc_template_url
  lxc_template_file_name = var.lxc_template_file_name
}

module "vm_example" {
  source = "./modules/proxmox_vm"

  node_name      = var.default_node
  name           = "${var.tenant}-demo01"
  pool_id        = var.pool_id
  datastore_id   = var.datastore_id
  template_vm_id = var.demo_template_vm_id
  bridge         = var.bridge
  ip             = var.demo_ip
  gateway        = var.gateway
}

module "lxc_example" {
  source = "./modules/proxmox_lxc"

  node_name        = var.default_node
  hostname         = "${var.tenant}-demolxc01"
  pool_id          = var.pool_id
  datastore_id     = var.datastore_id
  template_file_id = module.baseline.lxc_template_file_id
  bridge           = var.bridge
  ip               = var.demo_lxc_ip
  gateway          = var.gateway
}

# Golden sources are downloaded per tenant so no guest is cloned from a
# cross-tenant image (ADR-0013 §5). URLs are owner-provided from IPAM/mirrors
# and have NO defaults here -- they are never invented (AGENTS §1.5).
# The hardened VM template carrying qemu-guest-agent + cloud-init is built from
# these sources and promoted to a template as a separate, reviewed step.
#
# proxmox_download_file is used rather than the older
# proxmox_virtual_environment_download_file, which 0.127.0 deprecates for
# removal in v1.0 (attribute surface is identical).
resource "proxmox_download_file" "vm_image" {
  count = var.vm_image_url == null ? 0 : 1

  content_type        = "iso"
  datastore_id        = var.datastore_id
  node_name           = var.node_name
  file_name           = var.vm_image_file_name
  url                 = var.vm_image_url
  overwrite_unmanaged = true
}

resource "proxmox_download_file" "lxc_template" {
  count = var.lxc_template_url == null ? 0 : 1

  content_type        = "vztmpl"
  datastore_id        = var.datastore_id
  node_name           = var.node_name
  file_name           = var.lxc_template_file_name
  url                 = var.lxc_template_url
  overwrite_unmanaged = true
}

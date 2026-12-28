output "vm_image_file_id" {
  value       = try(proxmox_download_file.vm_image[0].id, null)
  description = "File id of the tenant golden VM image, or null when no url is set."
}

output "lxc_template_file_id" {
  value       = try(proxmox_download_file.lxc_template[0].id, null)
  description = "File id of the tenant golden LXC template, or null when no url is set."
}

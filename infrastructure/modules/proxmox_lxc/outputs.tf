output "id" {
  value = proxmox_virtual_environment_container.this.id
}

output "container_id" {
  value = proxmox_virtual_environment_container.this.vm_id
}

output "hostname" {
  value = proxmox_virtual_environment_container.this.initialization[0].hostname
}

output "ipv4" {
  value       = proxmox_virtual_environment_container.this.ipv4
  description = "Map of interface name to IPv4 address; empty until the container is running."
}

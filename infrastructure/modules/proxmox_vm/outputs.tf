output "id" { value = proxmox_virtual_environment_vm.this.id }
output "vm_id" { value = proxmox_virtual_environment_vm.this.vm_id }
output "name" { value = proxmox_virtual_environment_vm.this.name }
output "ipv4_addresses" {
  value       = proxmox_virtual_environment_vm.this.ipv4_addresses
  description = "Read via the guest agent; empty until the guest boots (agent.enabled)."
}

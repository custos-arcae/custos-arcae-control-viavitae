variable "node_name" {
  type        = string
  description = "Proxmox node the guest is created on."
}

variable "name" {
  type        = string
  description = "Guest name. Must follow ADR-0003 naming for this tenant."
}

variable "template_vm_id" {
  type        = number
  description = "VMID of the tenant golden VM template to clone."
}

variable "vm_id" {
  type        = number
  description = "Explicit VMID, or null to let Proxmox allocate one."
  default     = null
}

variable "pool_id" {
  type        = string
  description = "Tenant pool the guest belongs to (isolation)."
  default     = null
}

variable "datastore_id" {
  type    = string
  default = "local"
}

variable "cores" {
  type    = number
  default = 2
}

variable "sockets" {
  type    = number
  default = 1
}

variable "memory_mb" {
  type    = number
  default = 2048
}

variable "disk_gb" {
  type    = number
  default = 16
}

variable "bridge" {
  type        = string
  description = "Software bridge the guest attaches to."
  default     = "vmbr0"
}

variable "vlan_id" {
  type        = number
  description = "Optional VLAN tag on the guest NIC."
  default     = null
}

variable "ip" {
  type        = string
  description = "IPv4 config: 'dhcp' or 'A.B.C.D/PP'."
  default     = "dhcp"
}

variable "gateway" {
  type    = string
  default = null
}

variable "dns_domain" {
  type    = string
  default = null
}

variable "dns_servers" {
  type    = list(string)
  default = []
}

variable "admin_user" {
  type    = string
  default = "admin"
}

variable "ssh_keys" {
  type        = list(string)
  description = "Public key material only; no private keys (AGENTS §1.1)."
  default     = []
}

variable "tags" {
  type    = list(string)
  default = []
}

variable "start" {
  type    = bool
  default = true
}

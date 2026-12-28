variable "tenant" {
  type        = string
  description = "Tenant code (jol | vv | ja). Labels every guest; never a person."
}

variable "proxmox_api_endpoint" {
  type        = string
  description = "Proxmox VE API endpoint for this tenant's home node."
  default     = "https://127.0.0.1:8006/"
}

variable "proxmox_api_token_id" {
  type        = string
  description = "API token user+name, e.g. tf@pve!automation. NOT a secret; only half of api_token."
  default     = "TODO(platform-leads)@pve!TODO"
}

variable "proxmox_api_token_secret" {
  type        = string
  description = "API token secret (the part after =). Injected via TF_VAR_proxmox_api_token_secret; never committed."
  sensitive   = true
  default     = ""
}

variable "proxmox_tls_insecure" {
  type        = bool
  description = "Skip TLS verify. Leave false in production; true only for a lab with self-signed certs."
  default     = false
}

variable "default_node" {
  type        = string
  description = "Default Proxmox node name for this tenant's guests."
  default     = "TODO(platform-leads)"
}

variable "pool_id" {
  type        = string
  description = "Proxmox pool the tenant's guests belong to (pool isolation)."
  default     = "TODO(platform-leads)"
}

variable "datastore_id" {
  type        = string
  description = "Shared datastore for the golden image downloads and guest disks."
  default     = "local"
}

variable "bridge" {
  type        = string
  description = "Default VM/LXC bridge."
  default     = "vmbr0"
}

variable "gateway" {
  type        = string
  description = "Default IPv4 gateway (static; management VLAN has no DHCP)."
  default     = null
}

variable "demo_template_vm_id" {
  type        = number
  description = "VMID of this tenant's hardened golden VM template that demo guests clone from."
  default     = null
}

variable "demo_ip" {
  type        = string
  description = "IPv4 config for the demo VM ('dhcp' or 'IP/24')."
  default     = "dhcp"
}

variable "demo_lxc_ip" {
  type        = string
  description = "IPv4 config for the demo LXC ('dhcp' or 'IP/24')."
  default     = "dhcp"
}

# Golden-source images supplied by the owner from IPAM/mirrors; not invented here.
variable "vm_image_url" {
  type        = string
  description = "URL of the tenant's golden VM cloud image (owner-provided)."
  default     = null
}

variable "vm_image_file_name" {
  type        = string
  description = "Stored filename for the VM golden image."
  default     = null
}

variable "lxc_template_url" {
  type        = string
  description = "URL of the tenant's golden LXC template (owner-provided)."
  default     = null
}

variable "lxc_template_file_name" {
  type        = string
  description = "Stored filename for the LXC template."
  default     = null
}

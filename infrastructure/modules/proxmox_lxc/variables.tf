variable "node_name" {
  type = string
}
variable "hostname" {
  type = string
}
variable "template_file_id" {
  type        = string
  description = "vztmpl file id, e.g. local:vztmpl/ubuntu-24.04.tar.zst"
}
variable "container_id" {
  type    = number
  default = null
}
variable "pool_id" {
  type    = string
  default = null
}
variable "datastore_id" {
  type    = string
  default = "local"
}
variable "disk_gb" {
  type    = number
  default = 8
}
variable "cores" {
  type    = number
  default = 2
}
variable "memory_mb" {
  type    = number
  default = 1024
}
variable "swap_mb" {
  type    = number
  default = 512
}
variable "bridge" {
  type    = string
  default = "vmbr0"
}
variable "ip" {
  type    = string
  default = "dhcp"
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
variable "unprivileged" {
  type    = bool
  default = true
}
variable "start_on_boot" {
  type    = bool
  default = true
}
variable "tags" {
  type    = list(string)
  default = []
}

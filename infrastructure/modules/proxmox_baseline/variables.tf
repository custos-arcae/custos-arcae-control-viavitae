variable "node_name" {
  type        = string
  description = "Node the golden sources are downloaded to."
}

variable "datastore_id" {
  type        = string
  description = "Datastore holding the tenant's golden iso + vztmpl."
}

variable "vm_image_url" {
  type        = string
  description = "URL of the tenant golden VM cloud image. Owner-provided; no default."
  default     = null
}

variable "vm_image_file_name" {
  type        = string
  description = "Stored filename for the VM golden image. Owner-provided; no default."
  default     = null
}

variable "lxc_template_url" {
  type        = string
  description = "URL of the tenant golden LXC template. Owner-provided; no default."
  default     = null
}

variable "lxc_template_file_name" {
  type        = string
  description = "Stored filename for the LXC template. Owner-provided; no default."
  default     = null
}

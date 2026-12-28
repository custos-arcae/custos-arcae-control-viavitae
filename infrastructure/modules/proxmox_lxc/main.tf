resource "proxmox_virtual_environment_container" "this" {
  node_name     = var.node_name
  vm_id         = var.container_id
  pool_id       = var.pool_id
  unprivileged  = var.unprivileged
  start_on_boot = var.start_on_boot
  tags          = var.tags

  disk {
    datastore_id = var.datastore_id
    size         = var.disk_gb
  }

  cpu {
    cores = var.cores
  }

  memory {
    dedicated = var.memory_mb
    swap      = var.swap_mb
  }

  network_interface {
    name   = "eth0"
    bridge = var.bridge
  }

  operating_system {
    template_file_id = var.template_file_id
    type             = "ubuntu"
  }

  initialization {
    hostname = var.hostname

    ip_config {
      ipv4 {
        address = var.ip
        gateway = var.gateway
      }
    }

    dns {
      domain  = var.dns_domain
      servers = var.dns_servers
    }
  }
}

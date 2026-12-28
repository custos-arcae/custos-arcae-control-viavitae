resource "proxmox_virtual_environment_vm" "this" {
  node_name = var.node_name
  name      = var.name
  vm_id     = var.vm_id
  pool_id   = var.pool_id
  tags      = var.tags
  on_boot   = var.start

  clone {
    vm_id = var.template_vm_id
    full  = true
  }

  cpu {
    cores   = var.cores
    sockets = var.sockets
  }

  memory {
    dedicated = var.memory_mb
  }

  disk {
    interface    = "scsi0"
    datastore_id = var.datastore_id
    size         = var.disk_gb
  }

  # In bpg/proxmox 0.127.0 network_device is a list(object) ATTRIBUTE, not a
  # block, so every object key must be present; unset ones are given as null.
  network_device = [{
    bridge       = var.bridge
    model        = "virtio"
    firewall     = true
    enabled      = true
    disconnected = false
    vlan_id      = var.vlan_id
    mac_address  = null
    mtu          = null
    queues       = null
    rate_limit   = null
    trunks       = null
  }]

  agent {
    enabled = true
  }

  initialization {
    datastore_id = var.datastore_id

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

    user_account {
      username = var.admin_user
      keys     = var.ssh_keys
    }
  }
}

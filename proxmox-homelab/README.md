# 🖥️ Proxmox Homelab Setup

A complete guide to setting up Proxmox VE as your homelab hypervisor — including installation, networking, storage, VMs, and LXC containers.

## 📁 Project Structure

```
proxmox-homelab/
├── docs/                   # Step-by-step guides
│   ├── 01-install.md       # Proxmox installation
│   ├── 02-networking.md    # Bridges, VLANs, SDN
│   ├── 03-storage.md       # ZFS, LVM, NFS, Ceph
│   ├── 04-vms.md           # Creating & managing VMs
│   └── 05-backup.md        # Backup with Proxmox Backup Server
├── config/
│   ├── network/            # /etc/network/interfaces examples
│   ├── storage/            # Storage config examples
│   └── vm-templates/       # Cloud-init & VM config templates
```

## 🚀 Quick Start

1. Install Proxmox VE → [docs/01-install.md]    (docs/01-install.md)
2. Set up networking  → [docs/02-networking.md] (docs/02-networking.md)
3. Set up storage     → [docs/03-storage.md]    (docs/03-storage.md)
4. Set up VMs         → [docs/04-vms.md]        (docs/04-vms.md)
5. Set up backup      → [docs/05-backup.md]     (docs/05-backup.md)


## ⚙️ Common Services to Deploy

| Service             | Type     | Purpose          |
|                     |          |                  |
| Home Assistant      | VM / LXC | Home automation  |
| Pi-hole             | LXC      | DNS ad blocking  |
| TrueNAS             | VM       | NAS / storage    |
| Nginx Proxy Manager | LXC      | Reverse proxy    |


## 📋 Requirements

- x86-64 CPU with virtualization support (Intel VT-x / AMD-V)
- 8GB+ RAM (16GB recommended)
- 64GB+ SSD for Proxmox boot
- Additional drives for VM/container storage
- Proxmox VE ISO: https://www.proxmox.com/en/downloads



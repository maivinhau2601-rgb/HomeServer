# 🏠 HomeServer

A self-hosted home server stack built for networking, virtualisation, storage, and privacy.

---

## 📐 Architecture Overview
<img src="HomeLab-Topology.png">

---

## 🧩 Components

### 🔥 pfSense
- **Role**: Primary firewall, router, and network gateway
- **Features**: DHCP server, DNS resolver, firewall rules, VLAN management, traffic monitoring
- **Location**: Dedicated hardware / VM

---

### 🖥️ Proxmox VE
- **Role**: Bare-metal hypervisor managing all VMs and LXC containers
- **Features**: Web-based management UI, VM snapshots, live migration, resource monitoring
- **Hosts**: TrueNAS (VM), Web Server, Camera Server, WireGuard (LXC containers)

---

### 💾 TrueNAS
- **Role**: Network Attached Storage (NAS)
- **Features**: ZFS storage pools, SMB/NFS shares, snapshots, replication
- **Runs on**: Proxmox VM with raw disk passthrough
- **Used by**: Web server, camera server, and general file storage

---

### 🌐 Web Server
- **Role**: Hosts internal and/or external web services
- **Stack**: Nginx / Apache / Caddy *(update as needed)*
- **Features**: Reverse proxy, SSL termination, serving self-hosted apps
- **Runs on**: Proxmox LXC container

---

### 📷 Camera Server
- **Role**: Home surveillance and camera management
- **Stack**: Frigate / Shinobi / MotionEye *(update as needed)*
- **Features**: Live streams, motion detection, recording to TrueNAS storage
- **Runs on**: Proxmox LXC container

---

### 🔒 WireGuard
- **Role**: VPN server for secure remote access to the home network
- **Features**: Fast, modern VPN protocol, low overhead, peer-based access control
- **Runs on**: Proxmox LXC container
- **Access**: Allows secure tunneling back into the home network from anywhere

---

## 🌐 Network Layout

| Segment        | Purpose                          |
|----------------|----------------------------------|
| LAN            | Main trusted devices             |
| Server VLAN    | Proxmox, TrueNAS, containers     |
| IoT VLAN       | Cameras, smart home devices      |
| VPN Tunnel     | Remote access via WireGuard      |

---

## 📁 Repository Structure

```
HomeServer/
├── pfsense/          # Firewall rules, config backups
├── proxmox/          # VM/LXC configs, setup scripts
├── truenas/          # Pool config, share setup
├── webserver/        # Nginx/Caddy configs, app configs
├── camera/           # Camera server config
├── wireguard/        # WireGuard peer configs
└── README.md
```

---

## 🚀 Getting Started

1. Flash and configure **pfSense** on your gateway hardware
2. Install **Proxmox VE** on your server hardware
3. Create a **TrueNAS VM** in Proxmox with disk passthrough
4. Spin up LXC containers for **Web Server**, **Camera Server**, and **WireGuard**
5. Configure firewall rules in pfSense to segment traffic between VLANs
6. Connect remotely via WireGuard VPN

---

## 🔧 Maintenance

- **Proxmox backups**: Snapshot VMs regularly via Proxmox Backup Server or to TrueNAS
- **TrueNAS scrubs**: Schedule weekly ZFS scrubs to check data integrity
- **pfSense updates**: Keep firmware updated via System > Update
- **WireGuard peers**: Rotate keys periodically for security

---

## 📝 Notes

- Update component versions and stack details as the setup evolves
- Keep pfSense config XML backups in the `pfsense/` directory
- Store WireGuard peer configs securely — do not commit private keys to git

---

*Self-hosted. Self-managed. Self-reliant.*

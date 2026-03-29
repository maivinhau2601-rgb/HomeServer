# 🌐 Networking in Proxmox

## Default Bridge: vmbr0
Proxmox creates `vmbr0` during install — all VMs/LXC use this by default.
Navigate to this dir `/etc/network/interfaces` 
```
auto vmbr0
iface vmbr0 inet static
        address 192.168.30.100/24
        gateway 192.168.30.1
        bridge-ports nic0
        bridge-stp off
        bridge-fd 0
```

Unfortunately, I just have unmanaged switch and my router does not support Vlan , so we can not configure Vlan for isolation network 
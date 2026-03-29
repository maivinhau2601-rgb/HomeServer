# /etc/network/interfaces - Proxmox example config
# Adapt interface names (enp3s0, eth0, etc.) to match your hardware

auto lo
iface lo inet loopback

# Physical NIC (do not assign IP directly)
auto enp3s0
iface enp3s0 inet manual

# Main bridge - connected to physical NIC (internet-facing)
auto vmbr0
iface vmbr0 inet static
    address 192.168.1.10/24
    gateway 192.168.1.1
    bridge-ports enp3s0
    bridge-stp off
    bridge-fd 0

# Internal/isolated bridge - no physical NIC (VM-to-VM only)
auto vmbr1
iface vmbr1 inet static
    address 10.10.10.1/24
    bridge-ports none
    bridge-stp off
    bridge-fd 0

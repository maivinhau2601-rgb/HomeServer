# 📀 Proxmox VE Installation

## 1. Download ISO
Get the latest Proxmox VE ISO from:
https://www.proxmox.com/en/downloads/proxmox-virtual-environment

## 2. Flash to USB
I use Rufus app to help me this 
Get the latest Rufus from:
https://rufus.ie/en/

Then connect your usb to laptop/pc to copy Proxmox VE ISO to USB

## 3. Boot & Install
- Boot from USB
- Select "Install Proxmox VE"
- Choose target disk (this will be wiped)
- Set country, timezone, keyboard
- Set root password and email
- Configure network:
  - Hostname: `proxmox.local`
  - IP: `192.168.30.100/24` (I highly recommend to set the static IP on your router)
  - Gateway: `192.168.30.1`
  - DNS: `1.1.1.1`

## 4. Access Web UI
After reboot, navigate to:
```
https://192.168.30.100:8006
```
Login: `root` / (your password)


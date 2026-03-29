#!/bin/bash
# Create a reusable TrueNAS VM Template on Proxmox
# Run on Proxmox host as root
# After running, clone with: qm clone <TEMPLATEID> <NEWID> --name <VMNAME> --full

# --- Configuration ---
VMID=100
TEMPLATE_NAME="truenas-template"
STORAGE="nas-storage"         # Your Proxmox storage for VM disks
ISO_PATH="/mnt/nas-storage/TrueNAS.iso"  # Path to your TrueNAS ISO
MEMORY=4096
CORES=2
BRIDGE="vmbr0"
DISK_SIZE=32G                 # VM disk size for TrueNAS

# --- Create Base VM ---
echo "Creating TrueNAS VM ($VMID)..."
qm create $VMID --name $TEMPLATE_NAME --memory $MEMORY --cores $CORES \
  --net0 virtio,bridge=$BRIDGE --boot order=cd \
  --scsihw virtio-scsi-pci

# --- Add Disk ---
echo "Adding VM disk ($DISK_SIZE) to $STORAGE..."
qm set $VMID --scsi0 $STORAGE:$DISK_SIZE

# --- Attach TrueNAS ISO ---
echo "Attaching TrueNAS ISO..."
qm set $VMID --ide2 $ISO_PATH,media=cdrom

echo "=== TrueNAS VM $VMID created! ==="
echo "Now start the VM to install TrueNAS:"
echo "  qm start $VMID"
echo ""
echo "After installation, you can convert it to a template:"
echo "  qm template $VMID"
# 🖥️ Creating Virtual Machines

## Via Web UI
1. Click "Create VM"
2. Set Name and OS type
3. Upload ISO to local storage first
4. Set CPU, RAM, disk size
5. Set network to vmbr0
6. Start VM and install OS

## Via CLI (qm)
```bash
# Create VM
qm create 100 --name TrueNas --memory 6144  --cores 2 --net0 virtio,bridge=vmbr0

# Import disk
qm importdisk 100 TrueNas.iso local-lvm

# Set boot order
qm set 100 --boot c --bootdisk scsi0

# Start VM
qm start 100
```


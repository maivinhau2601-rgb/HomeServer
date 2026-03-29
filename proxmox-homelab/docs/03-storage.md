# 💾 Storage Setup

## Storage Types
| Type        | Best For                |
|             |                         |
| local (dir) | ISOs, backups, snippets |
| LVM-Thin    | VM disks (default)      |
| NFS/CIFS    | Network storage (NAS)   |


## How to add the new disk to logical volume

In this case, image we have one node (pve) with local and local-lvm, we want to add more storage for local-lvm 

Step 1: After pluging the new disk, check its directory (e.g., dev/sdb) on proxmox
Step 2: After knowing the directory, open the shell
Step 3: First we need to create the new disk to our current node - pvcreate dev/sdb
Step 4: Then we need to add the new disk to our current node (our Volume group) - vgextend pve dev/sdb
Step 5: Now we have to assign the local-lvm to add more storage (local-lvm = pve/data) - lvextend -l+100%FREE pve/data
Step 6: Finally we are ready to add the new disk to our local-lvm - lvresize --resizefs -l+100%FREE /dev/pve/data

## Add NFS Storage (from your NAS)
Datacenter → Storage → Add → NFS
- ID: `nas-storage`
- Server: `192.168.30.200`
- Export: `/mnt/pve/nas-storage`

## Recommended Layout
- `/dev/sda` – TrueNas ISO and storege (SSD, 128GB)
- `/dev/sdb` – LVM thin for VM/LXC storage
- NFS share from NAS for backups and ISOs

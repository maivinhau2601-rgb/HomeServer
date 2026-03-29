# Proxmox Storage Setup Guide

This guide explains how to configure storage in **Proxmox**, including local disks, TrueNAS integration, and AWS S3 backup options.

---

## 1. Proxmox Storage Overview

Proxmox allows you to define multiple types of storage for different purposes:

| Storage Name      | Type     | Content                  | Path / Target                   | Notes                                    |
|------------------ |----------|--------------------------|---------------------------------|----------------------------------------- |
| `local`           | Directory| VM disks, ISO, backups   | `/var/lib/vz`                   | Default local storage                    |
| `nas-storage`     | Directory| VM disks, ISO, backups   | `/mnt/pve/nas-storage`          | TrueNAS mounted via NFS/CIFS             |
| `local-lvm`       | LVM      | VM disks                 | `pve` (Volume Group)            | Thin-provisioned LVM for fast VM storage |
| `backup-s3`       | S3       | VM backups               | `s3://bucket-name`              | Offsite backup to AWS S3                 |
| `iso-images`      | Directory| ISO files                | `/var/lib/vz/template/iso`      | Only ISO files                           |

---

## 2. Adding Storage in Proxmox GUI

1. Navigate to **Datacenter → Storage → Add**  
2. Choose **Directory, LVM, NFS, or S3**  
3. Fill in the required fields:
   - **ID / Name:** Friendly storage name (e.g., `nas-storage`)  
   - **Type:** Directory, LVM, NFS, or S3  
   - **Content:** VM disks, ISO, containers, backups, or All  
   - **Path / Target:** Local path or remote storage target  
4. Click **Add** → Storage appears in Proxmox storage list  

---

## 3. Adding Storage via CLI

**Directory Storage Example (TrueNAS):**

pvesm add dir nas-storage --path /mnt/pve/nas-storage --content iso,backup,vztmpl

# Add a regular LVM storage for Proxmox
pvesm add lvm local-lvm --vgname pve --content rootdir

# NFS storage
pvesm add nfs nas-nfs --server 192.168.30.200 --export /mnt/nfs-storage --path /mnt/pve/nas-nfs --content iso,backup
# 💾 Backup & Restore

## Built-in Backup (vzdump)
Schedule via UI: Datacenter → Backup → Add

Or via CLI:
```bash
# Backup VM 100 to NFS storage
vzdump 100 --storage nas-storage --mode snapshot --compress zstd
```

## Proxmox Backup Server (PBS)
PBS is a dedicated backup appliance — run it as a separate VM or bare-metal machine.

### Add PBS to Proxmox:
Datacenter → Storage → Add → Proxmox Backup Server
- ID: `pbs`
- Server: `192.168.30.X`
- Datastore: `your-datastore`

### Schedule daily backups:
Datacenter → Backup → Add
- Storage: `pbs`
- Schedule: daily at 2:00 AM
- Mode: Snapshot
- Retention: 7 daily, 4 weekly

## Restore
```bash
# Restore VM from backup
qmrestore /var/lib/vz/dump/vzdump-qemu-100-*.vma.zst 100

# Restore LXC container
pct restore 101 /var/lib/vz/dump/vzdump-lxc-101-*.tar.zst
```

## Using AWS s3 to back up TrueNas
Step 1: Create a s3 bucket on AWS
Step 2: Create the LifeCycle rule
        To save money, I use Glacier Flexible Retrival for 10 days then moving to Glacier Deep Archive for 100 days
Step 3: Create the bucket policy
        This is my policy - I use VanVinh user for backup and restore activities
        {
            "Version": "2012-10-17",
            "Statement": [
                {
                    "Sid": "truenas-access",
                    "Effect": "Allow",
                    "Principal": {
                        "AWS": "arn:aws:iam::947782089662:user/VanVinh"
                    },
                    "Action": "*",
                    "Resource": "arn:aws:s3:::truenas-s3-backup-947782089662-ap-southeast-2-an/*"
                }
            ]
        }

Step 4: Configure Cloud Sync on TrueNAS
        Go to TrueNAS Web UI → Data Protection → Cloud Sync Tasks
        Click Add → Cloud Sync Task Wizard
        Destination Type: Amazon S3
        Fill in the following details:
                            Access Key → IAM user VanVinh access key
                            Secret Key → IAM user secret key
                            Bucket Name → truenas-s3-backup-947782089662-ap-southeast-2
                            Remote Path → Optional folder inside the bucket (e.g., /truenas-backups/)
                            Direction:
                                PUSH → Move data from TrueNas to S3
                                PULL → Move data from S3 to TrueNas
                            Transfer Mode:
                                COPY → Keeps local copy
                                SYNC → Syncs and deletes files not present locally

Step 5: Set Backup Schedule
        Choose Periodic schedule: daily, weekly, etc.
        Example: daily backup at 2:00 AM

Step 6: Test the Task
        Click Run Now in TrueNAS Cloud Sync Task
        Verify files appear in your S3 bucket

Step 7: Restore Backup (if needed)
        Go to TrueNAS → Cloud Sync Tasks → Restore
        Select the S3 bucket and path
        Choose restore destination on TrueNAS
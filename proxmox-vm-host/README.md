# Proxmox VE host configuration

Restic covers the files on the host. As root:

    set -a; source /etc/restic/servercrate.env; set +a
    restic backup /etc/pve /etc/network /etc/cron.d /root --tag proxmox-configs --exclude /etc/pve/priv

Whole VMs and containers belong in a Proxmox Backup Server datastore, not in Restic.

Full guide, with LXC data on ZFS snapshots: https://servercrate.net/restic-proxmox-backup/

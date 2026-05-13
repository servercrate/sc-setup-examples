# Proxmox VE host backup to ServerCrate

Backs up `/etc/pve`, `/var/lib/pve-cluster`, and Proxmox dumps to ServerCrate.

VM disks themselves should be dumped via `vzdump` first, then those dump files included in the Restic backup target.

See `proxmox-restic.sh` for the complete pipeline.

# ServerCrate setup examples

Config examples for a [ServerCrate](https://servercrate.net) Restic vault.

- [`linux-systemd/`](linux-systemd/INSTALL.md) - Daily backup with a systemd timer
- [`docker-compose-stacks/`](docker-compose-stacks/backup-volumes.sh) - Docker named volumes
- [`proxmox-vm-host/`](proxmox-vm-host/README.md) - Proxmox VE host configuration
- [`homeassistant/`](homeassistant/README.md) - Home Assistant

For TrueNAS, Synology, QNAP and Unraid see the [guides](https://servercrate.net/guides/).

The examples read your vault address and password from `/etc/restic/servercrate.env`; `linux-systemd/INSTALL.md` creates it. The key on your servers is append-only, so none of them prune: run retention from one trusted machine with your cleanup key ([how](https://servercrate.net/restic-retention-policy/)).

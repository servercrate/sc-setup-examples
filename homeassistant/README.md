# Home Assistant offsite backup

**Home Assistant OS as a VM on Proxmox:** back up the whole VM to a Proxmox Backup Server datastore.

**Container or Core:** back up the config directory with Restic on the host:

    set -a; source /etc/restic/servercrate.env; set +a
    restic backup /opt/homeassistant/config --tag ha-config --exclude '*/home-assistant.log'

Keep `.storage` in the backup: it holds your dashboards, users and integrations.

Full guide: https://servercrate.net/backup-homeassistant-offsite/

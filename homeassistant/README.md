# Home Assistant offsite backup to ServerCrate

For HA OS: use the official Backup integration with the SFTP target, then use `sc-pull.sh` to mirror those backups to your ServerCrate vault.

For HA Container/Supervised: mount your config directory and backup with Restic directly.

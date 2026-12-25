#!/usr/bin/env bash
# Back up all Docker named volumes to a ServerCrate vault. Run as root.
# Databases: dump them first, files copied from a running database may not restore.
set -euo pipefail
set -a; source /etc/restic/servercrate.env; set +a

restic backup /var/lib/docker/volumes \
  --tag docker-volumes \
  --exclude '*.sock' \
  --exclude /var/lib/docker/volumes/metadata.db

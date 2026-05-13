#!/usr/bin/env bash
# Backup all Docker named volumes via Restic to ServerCrate
set -euo pipefail
source /etc/restic/servercrate.env

TAG="$(hostname -s)-docker-volumes"

restic backup /var/lib/docker/volumes \
  --tag "$TAG" \
  --exclude '*.sock' \
  --exclude 'metadata.db.lock'

restic forget \
  --tag "$TAG" \
  --keep-daily 7 --keep-weekly 4 --keep-monthly 6 \
  --prune

# Daily backup with systemd

Run as root (`sudo -i`), from this folder.

    # Install Restic (Debian/Ubuntu)
    apt-get install -y restic

    # Place the files; an env file that exists is kept
    cp restic-backup.service restic-backup.timer /etc/systemd/system/
    mkdir -p /etc/restic
    [ -s /etc/restic/servercrate.env ] || install -m 600 servercrate.env.example /etc/restic/servercrate.env

    # Fill in your vault address, token and encryption password
    nano /etc/restic/servercrate.env

Save the file, then continue:

    # Once: create the repository in your new, empty vault
    set -a; source /etc/restic/servercrate.env; set +a
    restic init

    # Start the timer and run the first backup now
    systemctl daemon-reload
    systemctl enable --now restic-backup.timer
    systemctl start restic-backup.service

    # Check
    systemctl list-timers restic-backup.timer
    journalctl -u restic-backup.service -n 50 --no-pager
    restic snapshots

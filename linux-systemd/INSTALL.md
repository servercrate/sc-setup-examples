# Linux systemd setup

    # Install Restic (Debian/Ubuntu)
    apt-get install -y restic

    # Place files
    cp restic-backup.service /etc/systemd/system/
    cp restic-backup.timer /etc/systemd/system/
    mkdir -p /etc/restic
    cp servercrate.env.example /etc/restic/servercrate.env
    chmod 600 /etc/restic/servercrate.env

    # Edit /etc/restic/servercrate.env with your vault details

    # Initialize repo
    source /etc/restic/servercrate.env
    restic init

    # Enable + start timer
    systemctl daemon-reload
    systemctl enable --now restic-backup.timer

    # Verify
    systemctl list-timers restic-backup.timer
    journalctl -u restic-backup.service -f

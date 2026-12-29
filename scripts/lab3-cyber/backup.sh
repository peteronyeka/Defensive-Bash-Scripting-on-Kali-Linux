#!/bin/bash
# Lab 3, cyber exercise 2: automated, timestamped backup of /etc and /var/log
# Enhancement: the archive is made root-only, because it contains /etc/shadow.
# Setup:  sudo mkdir /backup
# Run:    sudo ./backup.sh

BACKUP_DIR="/backup"
DATE=$(date +"%Y%m%d%H%M")
tar -czf "$BACKUP_DIR/backup_$DATE.tar.gz" /etc /var/log
chmod 600 "$BACKUP_DIR/backup_$DATE.tar.gz"

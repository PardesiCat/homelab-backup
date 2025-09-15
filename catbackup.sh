#!/bin/bash
# =====================================================
# Homelab backup using Restic with cronjob Automation Script
# Written by  PardesiCat <contact@pardesicat.xyz>
# =====================================================

cat <<'EOF'

               ____               _           _     ____      _   
              |  _ \ __ _ _ __ __| | ___  ___(_)   / ___|__ _| |_ 
              | |_) / _` | '__/ _` |/ _ \/ __| |  | |   / _` | __|
              |  __/ (_| | | | (_| |  __/\__ \ |  | |__| (_| | |_ 
              |_|   \__,_|_|  \__,_|\___||___/_|___\____\__,_|\__|
                                              |_____|             


 Website :                                             https://pardesicat.xyz

EOF

sleep 5

# ========================
# CONFIG accroding to personal need
# ========================
BACKUP_REPO="/home/myusername/BACKUPS"
BACKUP_PATHS="/var/lib/docker /home/myserver"
EXCLUDES="--exclude /home/myserver/largedata"
export RESTIC_PASSWORD_FILE="$HOME/.restic-pass"


# ========================
# STOP DOCKER SERVICE
# ========================
echo -e "Stopping Docker service..."
sudo systemctl stop docker

# ========================
# RUN RESTIC BACKUP
# ========================
echo -e "Running Restic backup..."
restic -r $BACKUP_REPO backup $BACKUP_PATHS $EXCLUDES
# Or, if using an exclude file:
# restic -r $BACKUP_REPO backup $BACKUP_PATHS --exclude-file ~/exclude.txt

# ========================
# OPTIONAL: Cleanup old snapshots
# (Uncomment to enable snapshot retention policy)
# restic -r $BACKUP_REPO forget \
#   --keep-daily 7 \
#   --keep-weekly 4 \
#   --keep-monthly 6 \
#   --prune

# ========================
# START DOCKER SERVICE
# ========================
echo -e "Starting Docker service..."
sudo systemctl start docker

echo -e "Backup complete!"


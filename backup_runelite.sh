#!/bin/bash

# Configuration
BACKUP_DIR="$HOME/RuneLite_Backups"
DATE=$(date +'%Y-%m-%d_%H-%M-%S')
RUNELITE_DIR="$HOME/.runelite"

echo "========================================="
echo "   RuneLite Profiles & Screens Backup"
echo "========================================="

# Create backup directory if it doesn't exist
if [ ! -d "$BACKUP_DIR" ]; then
    echo "[*] Creating backup folder at $BACKUP_DIR..."
    mkdir -p "$BACKUP_DIR"
fi

# Check if RuneLite configuration directory exists
if [ -d "$RUNELITE_DIR" ]; then
    echo "[*] Backing up settings and screenshots..."
    
    # Archive settings and screenshots into a zip file
    tar -czf "$BACKUP_DIR/runelite_backup_$DATE.tar.gz" -C "$HOME" .runelite
    
    if [ $? -eq 0 ]; then
        echo "[✔] Backup completed successfully!"
        echo "[✔] File saved as: $BACKUP_DIR/runelite_backup_$DATE.tar.gz"
    else
        echo "[✘] Failed to create backup archive."
    fi
else
    echo "[✘] Error: No RuneLite configuration directory found at $RUNELITE_DIR."
    echo "Make sure you have launched the game at least once."
fi

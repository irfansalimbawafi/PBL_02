#!/bin/bash

SOURCE="$HOME"
BACKUP="$HOME/Backup"
LIST="$SOURCE/file_backup1.txt"
TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
ARCHIVE="$SOURCE/backup_$TIMESTAMP.tar.gz"

mkdir -p "$BACKUP"

# Cari file
find "$SOURCE" -type f \( -name "*.pdf" -o -name ".docs" \) -mtime -7  > "$LIST"

# Kompres
tar -czsv "$ARCHIVE" "$BACKUP/"

# Log
echo "Backup sukses: backup_$TIMESTAMP.tar.gz pada $(date)" >> "$BACKUP/backup.log"

# Notifikasi
if [ $? -eq 0 ]; then
echo "Backup sukses!"
else
echo "Backup gagal!"
fi


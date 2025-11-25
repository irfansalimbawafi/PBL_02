# Project Based Learning 02 - Sistem Backup Otomatis
Langkah - langkah
1) Membuat folder Backup
mkdir -p /home/irfan/Backup
2)
Mencari file yang akan di backup
find /home/irfan -type f \( -name "*.pdf" -o -name "*.docs"\) -mtime -7
3) Menyalin hasil pencarian ke folder Backup
find /home/irfan -type f \( -name "*.pdf" -o -name "*.docs"\) -mtime -7 -exec cp {} /home/irfan/Backup \;
4) Membuat arsip kompresi hasil backup
tar -czvf /home/irfan/Backup/backup_20251125_221731.tar.gz -C /home/irfan/Backup .
5) Menyimpan log proses Backup
echo "Backup berhasil pada Sel 25 Nov 2025 22:17:31 WITA" >> /home/irfan/Backup/backup.log

#!/bin/bash

# -----------------------------
# Variables
# -----------------------------
DATE=$(date +%F)
SOURCE_DIR="/home/ec2-user/backup_data"
BACKUP_FILE="/tmp/backup-$DATE.tar.gz"
S3_BUCKET="s3://automated-cloud-backup-imran"
LOG_FILE="/home/ec2-user/backup_script/backup.log"

# -----------------------------
# Create Backup
# -----------------------------
echo "[$(date)] Backup started" >> $LOG_FILE

tar -czf $BACKUP_FILE $SOURCE_DIR

if [ $? -eq 0 ]; then
    echo "[$(date)] Backup compression successful" >> $LOG_FILE
else
    echo "[$(date)] Backup compression FAILED" >> $LOG_FILE
    exit 1
fi

# -----------------------------
# Upload to S3
# -----------------------------
aws s3 cp $BACKUP_FILE $S3_BUCKET

if [ $? -eq 0 ]; then
    echo "[$(date)] Backup uploaded to S3 successfully" >> $LOG_FILE
else
    echo "[$(date)] S3 upload FAILED" >> $LOG_FILE
    exit 1
fi

# -----------------------------
# Cleanup
# -----------------------------
rm -f $BACKUP_FILE
echo "[$(date)] Temporary files cleaned" >> $LOG_FILE
echo "[$(date)] Backup completed successfully" >> $LOG_FILE

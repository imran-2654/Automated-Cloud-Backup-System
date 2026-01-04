# Automated Cloud Backup System (Linux + AWS)

## 📌 Project Overview
This project automates the backup of Linux server data and securely stores it in AWS S3.  
The backup runs automatically using cron jobs without manual intervention.

---

## 🛠 Technologies Used
- Linux (Amazon Linux 2023)
- Bash Scripting
- AWS EC2
- AWS S3
- AWS IAM
- AWS CLI
- Cron Jobs

---

## ⚙️ How It Works
1. Important Linux data is stored in a directory.
2. A bash script compresses the data.
3. The compressed backup is uploaded to AWS S3.
4. The script runs daily using a cron job.
5. Logs are generated for monitoring.

---

## 📂 Project Structure
backup_script/
├── backup.sh
├── backup.log
└── README.md

---

## ⏰ Cron Job Configuration
0 2 * * * /home/ec2-user/backup_script/backup.sh

---

## 🔐 Security
- IAM user used instead of root
- AWS credentials configured using AWS CLI
- Backup stored outside the server in S3

---

## 🎯 Use Case
- Server crash recovery
- Disaster recovery planning
- Automated daily backups
- Production Linux servers

---

## 🧠 Author
Imran Tamboli


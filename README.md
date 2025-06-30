# CTFtime-Bot-AWS-Automation

# 🎯 CTFTime-Bot: Automated CTF Event Broadcaster & Cloud Logger

This project automates the retrieval of upcoming Capture The Flag (CTF) events from the [CTFTime.org API](https://ctftime.org/api/v1/), reformats them with timezone localization, and sends the message to a Microsoft Teams channel via webhook. The script is hosted on AWS EC2 with full CI/CD deployment and cron-based scheduling.

---

## 🚀 Features

- 🕒 **Automated Scheduler** using `cron` to run every minute/hour
- 🌐 **CTFTime API Integration** to fetch upcoming events
- 🧠 **Timezone Conversion** to Malaysia Time (MYT)
- 📨 **Message Formatting & Webhook Integration** with Microsoft Teams
- ☁️ **Hosted on AWS EC2**, configured via advanced user-data script
- 🔁 **CI/CD Pipeline** via GitHub Actions for automatic deployments
- 📂 **Cloud Log Storage** by pushing log files to AWS S3 via IAM-restricted role

---

## 🔧 Project Components

| Component | Description |
|----------|-------------|
| `CTFScript.py` | Main Python script to fetch, reformat, and post CTF data |
| `cron job` | Scheduled task to run the script and upload logs |
| `user-data.sh` | EC2 bootstrap script to install Python, cron, AWS CLI, and set timezone |
| GitHub Actions | CI/CD pipeline to push changes to EC2 |
| S3 Logging | Log file (`ctftime.log`) is stored and rotated to S3 securely |

---

## 🧪 How It Works

1. On EC2 startup, user-data installs dependencies, creates folders, and sets timezone.
2. A cron job runs `CTFScript.py` every day 9.00am and writes logs to `ctftime.log`.
3. After each run, the log is automatically pushed to an S3 bucket.
4. Any GitHub push triggers the `deploy.yml` GitHub Actions workflow:
    - Python script is tested for syntax
    - It’s securely uploaded to EC2
    - A deployment log entry is appended to `ctftime.log`

---

## 🔐 Security Highlights

- EC2 IAM role is scoped to **write-only to S3** (`PutObject`)
- SSH keys are stored securely in GitHub Secrets
- Cron job runs as a **non-root `ec2-user`**, respecting least privilege
- Logs are centralized in a cloud bucket for audit and monitoring

---

## 📌 Deployment Notes

- Need to configure your EC2 timezone (done in user-data)
- Python 3, cron and AWS CLI must be installed on EC2 (done in user-data)
- Your `.pem` SSH key is stored securely in GitHub Secrets as `EC2_SSH_KEY`
- EC2 public IP is stored in GitHub Secret as `EC2_HOST`
- Make sure the script and log file are owned by `ec2-user`

---

## ✅ Skills Demonstrated

- Infrastructure Automation (AWS EC2, user-data)
- CI/CD with GitHub Actions
- Python scripting and API integration
- Secure key and permission handling
- Real-world cron + S3 log pipeline

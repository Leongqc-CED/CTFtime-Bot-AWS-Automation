#!/bin/bash

# Set timezone to MYT
timedatectl set-timezone Asia/Kuala_Lumpur

# Install dependencies
yum update -y
yum install -y python3 git curl unzip cronie

# Install pip and Python module
pip3 install requests

# Install AWS CLI v2
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install

# Setup script directory
mkdir -p /home/ec2-user/ctftime-bot
cd /home/ec2-user/ctftime-bot

# Add the Python script
cat > CTFScript.py << 'EOF'
#!/usr/bin/env python3

import requests
from datetime import datetime

def main():
    url = "https://ctftime.org/api/v1/events/?limit=3"
    res = requests.get(url)
    if res.status_code == 200:
        events = res.json()
        for event in events:
            name = event["title"]
            start = event["start"]
            print(f"[{datetime.now()}] Upcoming CTF: {name} at {start}")

if __name__ == "__main__":
    main()
EOF

chmod +x CTFScript.py

# Add cron job
(crontab -l 2>/dev/null; echo "0 * * * * /usr/bin/python33 /home/ec2-user/ctftime-bot/CTFScript.py >> /home/ec2-user/ctftime-bot/ctftime.log 2>&1 && /usr/local/bin/aws s3 cp /home/ec2-user/ctftime-bot/ctftime.log s3://ctftime-logs-enoch/ctftime-$(date +\%Y\%m\%d\%H\%M).log") | crontab -

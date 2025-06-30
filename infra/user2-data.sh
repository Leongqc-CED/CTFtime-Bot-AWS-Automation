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
touch CTFScript.py

chmod +x CTFScript.py

# Add cron job
(crontab -l 2>/dev/null; echo "0 9 * * * /usr/bin/python3 /home/ec2-user/ctftime-bot/CTFScript.py >> /home/ec2-user/ctftime-bot/ctftime.log 2>&1 && /usr/local/bin/aws s3 cp /home/ec2-user/ctftime-bot/ctftime.log s3://ctftime-logs/ctftime-bot.log") | crontab -e

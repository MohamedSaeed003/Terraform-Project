#!/bin/bash
sudo dnf update -y
sudo dnf install -y httpd

# Get private IP
PRIVATE_IP=$(hostname -I | awk '{print $1}')

# Write HTML page
echo "Hello from Private-EC2 $HOSTNAME" > /var/www/html/index.html

sudo systemctl enable httpd
sudo systemctl start httpd
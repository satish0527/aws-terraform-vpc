#!/bin/bash
dnf install -y nginx
sed -i 's/listen       80;/listen       8080;/g' /etc/nginx/nginx.conf
systemctl enable --now nginx
echo "Hello from App Tier (Port 8080)" > /usr/share/nginx/html/index.html

#!/bin/bash
dnf install -y nginx
systemctl enable --now nginx
echo "Hello from Web Tier" > /usr/share/nginx/html/index.html

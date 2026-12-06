#!/bin/bash
# Automated setup for the Module 02 Linux web server (Ubuntu 22.04)
# Usage: sudo bash setup.sh
set -e

echo "[1/5] Updating system..."
apt update && apt upgrade -y

echo "[2/5] Installing Nginx and UFW..."
apt install -y nginx ufw

echo "[3/5] Configuring firewall..."
ufw allow 22/tcp
ufw allow 'Nginx Full'
ufw --force enable

echo "[4/5] Deploying web page..."
cp "$(dirname "$0")/index.html" /var/www/html/index.html

echo "[5/5] Starting Nginx..."
systemctl enable --now nginx
nginx -t && systemctl reload nginx

echo "Done. Visit: http://$(curl -s ifconfig.me)"

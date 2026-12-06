# Linux Server Deployment

**Flow:** Create VM → Configure Linux → Secure Access → Deploy Service → Test Connectivity

## Step 1 — Create VM
1. Sign in to the cloud console (AWS EC2 free tier used here).
2. Launch instance: **Ubuntu Server 22.04 LTS**, type `t2.micro` / `t3.micro`.
3. Create a key pair and download it (keep it private).
4. Security group: allow **22** (My IP), **80** and **443** (anywhere).
5. Launch and note the **public IP**.

## Step 2 — Configure Linux
```bash
ssh -i mykey.pem ubuntu@<PUBLIC_IP>
sudo apt update && sudo apt upgrade -y
sudo adduser devuser
sudo usermod -aG sudo devuser
sudo timedatectl set-timezone Asia/Kolkata
```

## Step 3 — Secure Access
```bash
# SSH key for new user
sudo mkdir -p /home/devuser/.ssh
sudo cp ~/.ssh/authorized_keys /home/devuser/.ssh/
sudo chown -R devuser:devuser /home/devuser/.ssh
sudo chmod 700 /home/devuser/.ssh && sudo chmod 600 /home/devuser/.ssh/authorized_keys

# Harden SSH
sudo sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication no/' /etc/ssh/sshd_config
sudo sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config
sudo systemctl restart ssh

# Firewall
sudo ufw allow 22/tcp
sudo ufw allow 'Nginx Full'
sudo ufw enable
```

## Step 4 — Deploy Service (Nginx)
```bash
sudo apt install nginx -y
sudo systemctl enable --now nginx
sudo cp index.html /var/www/html/index.html
sudo nginx -t && sudo systemctl reload nginx
```
Custom page: [`index.html`](index.html)

## Step 5 — Test Connectivity
```bash
sudo systemctl status nginx          # should be active (running)
curl -I http://localhost             # HTTP/1.1 200 OK
curl -I http://<PUBLIC_IP>           # from my own computer
```
Open `http://<PUBLIC_IP>` in a browser — the custom page loads.

## Step 6 — Cleanup
Stop or terminate the instance in the console to avoid charges.

> 📸 Screenshots to add: `vm-running.png`, `website-live.png`.

# SSH Key Setup

SSH keys use a **private key** (kept secret on my computer) and a **public key** (placed on the server). Login works without sending a password.

## 1. Generate a key pair (on my local machine)
```bash
ssh-keygen -t ed25519 -C "pranav-internship"
# Saved to ~/.ssh/id_ed25519 (private) and ~/.ssh/id_ed25519.pub (public)
```

## 2. Copy the public key to the server
```bash
ssh-copy-id -i ~/.ssh/id_ed25519.pub ubuntu@<SERVER_PUBLIC_IP>
```
Manual alternative: paste the contents of `id_ed25519.pub` into `~/.ssh/authorized_keys` on the server.

Correct permissions on the server:
```bash
chmod 700 ~/.ssh
chmod 600 ~/.ssh/authorized_keys
```

## 3. Log in with the key
```bash
ssh -i ~/.ssh/id_ed25519 ubuntu@<SERVER_PUBLIC_IP>
```
If using an AWS `.pem` file:
```bash
chmod 400 mykey.pem
ssh -i mykey.pem ubuntu@<SERVER_PUBLIC_IP>
```

## 4. Disable password login (hardening)
Edit `/etc/ssh/sshd_config`:
```
PasswordAuthentication no
PermitRootLogin no
PubkeyAuthentication yes
```
Apply:
```bash
sudo systemctl restart ssh
```
> ⚠️ Test key login in a **second terminal** before closing your current session.

## Security
- Never share or upload the private key (`id_ed25519` / `.pem`).
- Only the `.pub` file is safe to share.

> 📸 Add `ssh-login.png` to `screenshots/`.

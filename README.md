# Linux, Networking & Cloud Infrastructure

**Internship:** Cloud Computing Internship — Codomax Digital Solutions
**Module:** 02 — Linux, Networking & Cloud Infrastructure (24/08/2026 – 28/08/2026)
**Author:** Pranav Vashistha

---

## 📌 Overview

This repository documents my work for Module 02. I practiced the Linux command line, set up SSH key authentication, studied core networking concepts (IP addressing, DNS, ports, firewalls, security groups) and deployed a secured Linux web server on a cloud VM.

## 🎯 Objectives

1. Learn Linux CLI operations: files/permissions, users/groups, process management, services and SSH keys.
2. Learn IP addressing, DNS setup, ports, firewalls and security group configuration.
3. Deploy a Linux server: **Create VM → Configure Linux → Secure Access → Deploy Service → Test Connectivity.**

## 🗂️ Repository Structure

```
├── README.md
├── architecture-diagram.png        (add your diagram)
├── 01-linux-cli/commands.md
├── 02-ssh-keys/ssh-setup.md
├── 03-networking/networking-notes.md
└── 04-server-deployment/
    ├── deployment-steps.md
    ├── setup.sh
    └── index.html
```

## 🏗️ Architecture

```
 User (Browser)
      │  HTTP :80 / SSH :22
      ▼
 Internet ──► Cloud Security Group (allows 22, 80, 443)
                    │
                    ▼
             Linux VM (Ubuntu) ── UFW firewall
                    │
                    ▼
               Nginx web server ──► index.html
```

## 🛠️ Tools & Technologies

- Cloud: AWS EC2 free tier (Azure / GCP work the same way)
- OS: Ubuntu Server 22.04 LTS
- Web server: Nginx
- Firewall: UFW + Cloud Security Group
- Access: OpenSSH with key-based authentication

## 🚀 Implementation Summary

### 1. Linux CLI
Practiced file management, permissions (`chmod`, `chown`), users and groups, process management and `systemctl` services. Details: [`01-linux-cli/commands.md`](01-linux-cli/commands.md)

### 2. SSH Keys
Generated an SSH key pair, installed the public key on the server and logged in without a password. Details: [`02-ssh-keys/ssh-setup.md`](02-ssh-keys/ssh-setup.md)

### 3. Networking
Studied IP addressing, DNS, ports, firewalls and security groups. Details: [`03-networking/networking-notes.md`](03-networking/networking-notes.md)

### 4. Server Deployment
| Step | What I did |
|------|-----------|
| Create VM | Launched a free-tier Ubuntu instance |
| Configure Linux | Updated packages, created a non-root user |
| Secure Access | SSH keys only, password login disabled, UFW + security group |
| Deploy Service | Installed Nginx and served a custom page |
| Test Connectivity | Opened the public IP in a browser, tested with `curl` |

Full steps: [`04-server-deployment/deployment-steps.md`](04-server-deployment/deployment-steps.md)

## 📸 Screenshots

> Add your own screenshots in each `screenshots/` folder and link them here.

| Proof | File |
|-------|------|
| VM running | `04-server-deployment/screenshots/vm-running.png` |
| SSH login | `02-ssh-keys/screenshots/ssh-login.png` |
| Firewall status | `03-networking/screenshots/ufw-status.png` |
| Website in browser | `04-server-deployment/screenshots/website-live.png` |

## ⚠️ Challenges & Solutions

| Challenge | Solution |
|-----------|----------|
| `Permission denied (publickey)` on SSH | Fixed key file permission with `chmod 400 key.pem` and used the correct username (`ubuntu`) |
| Website not loading | Opened port 80 in the security group and allowed Nginx in UFW |
| Locked out risk after enabling UFW | Allowed port 22 **before** running `ufw enable` |

*(Replace with the real problems you faced.)*

## 💡 Key Learnings

- Linux permissions and users are the foundation of server security.
- Key-based SSH is much safer than passwords.
- A service is reachable only if the app, the OS firewall **and** the cloud security group all allow it.
- DNS maps names to IPs; ports identify which service on the server to reach.

## 🔐 Security Note

No private keys, passwords or secrets are stored in this repository. The VM was stopped/terminated after testing to avoid charges.

## 🔗 Links

- LinkedIn Post: _add your link here_

---
*Submitted as part of the Codomax Digital Solutions Cloud Computing Internship.*

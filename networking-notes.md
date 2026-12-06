# Networking Notes

## 1. IP Addressing
- **IPv4**: 32-bit address, e.g. `192.168.1.10`. **IPv6**: 128-bit.
- **Public IP**: reachable from the internet. **Private IP**: only inside a network.
- Private ranges: `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`.
- **CIDR**: `10.0.0.0/24` means the first 24 bits are the network → 256 addresses.
- **Gateway**: the router used to reach other networks. **Subnet**: a smaller slice of a network.

## 2. DNS (Domain Name System)
DNS translates names (`example.com`) to IP addresses.
| Record | Purpose |
|--------|---------|
| A | Name → IPv4 address |
| AAAA | Name → IPv6 address |
| CNAME | Alias to another name |
| MX | Mail server |
| TXT | Text data (verification, SPF) |

Setup idea: point an **A record** of your domain to the VM's public IP.
```bash
nslookup google.com
dig google.com
```

## 3. Ports
| Port | Service |
|------|---------|
| 22 | SSH |
| 80 | HTTP |
| 443 | HTTPS |
| 53 | DNS |
| 3306 | MySQL |

```bash
ss -tuln            # listening ports
sudo ss -tulpn      # with process names
```

## 4. Firewalls
**UFW (host firewall on the VM):**
```bash
sudo ufw allow 22/tcp      # do this BEFORE enabling!
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw enable
sudo ufw status verbose
```

## 5. Cloud Security Groups
A security group is a virtual firewall around the VM, managed in the cloud console.
| Type | Protocol | Port | Source |
|------|----------|------|--------|
| SSH | TCP | 22 | My IP only |
| HTTP | TCP | 80 | 0.0.0.0/0 |
| HTTPS | TCP | 443 | 0.0.0.0/0 |

- Security groups are **stateful** (reply traffic is allowed automatically).
- Principle of least privilege: open only what is needed.

## 6. Diagnostic Commands
```bash
ip a                     # network interfaces and IPs
ping -c 4 8.8.8.8        # connectivity test
curl -I http://<IP>      # check HTTP response
traceroute google.com    # path to destination
```

> 📸 Add `ufw-status.png` to `screenshots/`.

# 02 - Scanning & Enumeration

Active interaction with targets. Port scanning, service identification, and deep enumeration.

## Subcategories

```
02-scanning-enumeration/
├── port-scanning/       # Nmap, Rustscan, Masscan
├── service-enum/        # SMB, LDAP, SNMP, NFS, etc.
├── web-enum/            # Directory/vhost fuzzing
├── os-fingerprinting/   # OS detection techniques
└── scripts/             # Custom enumeration scripts
```

## Key Tools (Priority Order)

### Tier 1 - Daily Drivers
| Tool | Purpose | Time to Learn |
|------|---------|--------------|
| **Nmap** | Port scan, service/version/OS detection, NSE scripts | 1 week (deep) |
| **Rustscan** | Ultra-fast port scan, pipes to Nmap | 1 hour |
| **Gobuster / ffuf / feroxbuster** | Directory, file, vhost fuzzing | 3 hours each |
| **Enum4linux-ng** | SMB/Samba/Windows enumeration | 2 hours |
| **NetExec (nxc)** | SMB/LDAP/WinRM enum + credential spraying | 4 hours |

### Tier 2 - Specialized
| Tool | Purpose | Time to Learn |
|------|---------|--------------|
| **Masscan** | Internet-scale fast TCP scanning | 2 hours |
| **Nikto** | Web server vulnerability scanner | 1 hour |
| **WhatWeb** | Web technology fingerprinting | 30 min |
| **Netdiscover** | ARP-based local host discovery | 30 min |
| **snmpwalk / onesixtyone** | SNMP enumeration | 2 hours |
| **nbtscan** | NetBIOS scanning | 30 min |
| **ldapsearch** | Direct LDAP queries | 2 hours |

## Nmap Essentials (Master These)

```bash
# Discovery scan (no port scan)
nmap -sn 10.10.10.0/24

# Fast TCP SYN scan all ports
nmap -sS -p- --min-rate 5000 -oN scan.txt TARGET

# Detailed scan on found ports
nmap -sCV -p 22,80,445 -oN detailed.txt TARGET

# UDP top ports (slow but important)
nmap -sU --top-ports 50 TARGET

# Vulnerability scripts
nmap --script vuln TARGET

# SMB enumeration
nmap --script smb-enum-shares,smb-enum-users -p 445 TARGET
```

## Enumeration by Service (Cheat Sheet)

| Port | Service | First Commands |
|------|---------|---------------|
| 21 | FTP | `nmap --script ftp-anon`, try anonymous login |
| 22 | SSH | Banner grab, check version for CVEs |
| 25 | SMTP | `smtp-user-enum`, VRFY/EXPN commands |
| 53 | DNS | Zone transfer: `dig axfr @ns domain.com` |
| 80/443 | HTTP/S | `gobuster dir`, `nikto`, view source, check robots.txt |
| 110/143 | POP3/IMAP | Banner grab, try default creds |
| 135 | MSRPC | `rpcclient -U "" -N TARGET` |
| 139/445 | SMB | `enum4linux-ng`, `smbclient -L`, `nxc smb` |
| 389 | LDAP | `ldapsearch -x -H ldap://TARGET -b "DC=domain,DC=com"` |
| 1433 | MSSQL | `nxc mssql`, `impacket-mssqlclient` |
| 3306 | MySQL | `mysql -h TARGET -u root` |
| 3389 | RDP | `nxc rdp`, check NLA |
| 5985 | WinRM | `evil-winrm -i TARGET -u USER -p PASS` |

## Practice

- TryHackMe: "Nmap" room, "Network Services" 1 & 2
- HackTheBox: Any Starting Point machine
- VulnHub: Kioptrix Level 1

## Time Investment

~3-4 weeks. Nmap alone deserves a full week of dedicated practice.

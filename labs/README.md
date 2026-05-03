# Labs - Home Lab Setup

Configuration files, VM setups, and practice environment documentation.

## Recommended Lab Architecture

```
Host Machine (Kali Linux / Linux)
├── VirtualBox / VMware
│   ├── Kali Linux (attack machine)
│   ├── Metasploitable 2/3 (vulnerable Linux)
│   ├── DVWA (vulnerable web app)
│   ├── Windows Server 2019 (DC for AD lab)
│   ├── Windows 10/11 (AD workstation x2)
│   └── VulnHub VMs (as needed)
└── Networking
    ├── NAT Network (internet access)
    ├── Internal Network (isolated lab)
    └── Host-Only (management)
```

## Quick Start Lab Setup

### Phase 1: Basic Attack Lab
1. Install VirtualBox or VMware
2. Download Kali Linux VM (official image)
3. Download Metasploitable 2
4. Set both on same internal network
5. Practice: scan, enumerate, exploit Metasploitable

### Phase 2: Web App Lab
1. Install DVWA on a Linux VM (or Docker)
2. Install bWAPP or OWASP WebGoat
3. Configure Burp Suite proxy
4. Practice OWASP Top 10 locally

### Phase 3: AD Lab (Critical)
1. Windows Server 2019 eval (free 180-day trial from Microsoft)
2. Promote to Domain Controller
3. Add 2x Windows 10 workstations to domain
4. Create users, groups, GPOs, service accounts
5. Intentionally misconfigure: Kerberoastable SPNs, ADCS, LLMNR enabled
6. Practice BloodHound, Responder, Impacket attacks

## Resources

- Microsoft Evaluation ISOs: https://www.microsoft.com/en-us/evalcenter/
- Metasploitable: https://sourceforge.net/projects/metasploitable/
- VulnHub: https://www.vulnhub.com/
- DVWA: https://github.com/digininja/DVWA

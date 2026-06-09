# Labs - Home Lab Setup

Configuration files, VM setups, and practice environment documentation.

## Toolkit Bootstrap

Host is **Ubuntu 24.04, not Kali** — installs route via pipx/go/manual, not Kali apt.

Run the idempotent installer (safe to re-run, prompts sudo at apt + metasploit steps):

```bash
./labs/setup.sh
# skip sections:  SKIP_MSF=1 SKIP_DOCKER=1 ./labs/setup.sh
```

Covers the ROI-ranked stack from `../LEARNING_PATH.md`: hashcat/john/gobuster/nikto/seclists
(apt), impacket/netexec/bloodhound/certipy/responder (pipx), ffuf/nuclei (go), metasploit,
BloodHound CE compose, LinPEAS/WinPEAS, wordlist symlinks.

**Status (2026-06-09):** installed → nmap, smbclient, sqlmap, ffuf. Pending → everything
else above (run `setup.sh`). Manual (not apt): Burp Community / Caido (pick one), wifite
(needs monitor-mode USB adapter).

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

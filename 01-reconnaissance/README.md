# 01 - Reconnaissance & OSINT

The first phase of any engagement. Gather maximum intelligence before touching the target.

## Subcategories

```
01-reconnaissance/
├── passive-osint/       # No direct target interaction
├── active-recon/        # Direct target interaction (DNS, whois)
├── subdomain-enum/      # Subdomain discovery
├── email-harvesting/    # Employee/email enumeration
└── scripts/             # Custom recon automation
```

## Key Tools (Priority Order)

### Tier 1 - Learn First
| Tool | Purpose | Time to Learn |
|------|---------|--------------|
| **theHarvester** | Email, subdomain, employee enum | 2 hours |
| **Amass** | Subdomain enumeration (gold standard) | 4 hours |
| **Subfinder** | Fast passive subdomain discovery | 1 hour |
| **Shodan** | Internet-connected device search | 3 hours |
| **whois / dig / host** | Domain/DNS basics | 1 hour |
| **crt.sh** | Certificate transparency log search | 30 min |

### Tier 2 - Build Depth
| Tool | Purpose | Time to Learn |
|------|---------|--------------|
| **Recon-ng** | Modular recon framework | 4 hours |
| **SpiderFoot** | Automated OSINT aggregation (200+ modules) | 3 hours |
| **Maltego** | Visual link analysis | 4 hours |
| **Censys** | Certificate/TLS-focused device search | 2 hours |
| **DNSRecon** | DNS zone transfers, enumeration | 2 hours |
| **OSINT Framework** | Resource directory (not a tool) | Browse as needed |

## Methodology

1. Define scope and objectives
2. Passive OSINT: theHarvester, Shodan, crt.sh, Google dorks, LinkedIn
3. Subdomain enumeration: Amass + Subfinder (combine results)
4. DNS enumeration: zone transfers, record types, reverse DNS
5. Technology fingerprinting: Wappalyzer, WhatWeb
6. Document everything before moving to active scanning

## Practice

- TryHackMe: "OSINT" and "Google Dorking" rooms
- HackTheBox: OSINT challenges
- TraceLabs OSINT CTF events
- Practice Google dorking: `site:`, `inurl:`, `intitle:`, `filetype:`, `intext:`

## Time Investment

~2-3 weeks for solid proficiency across Tier 1 tools.

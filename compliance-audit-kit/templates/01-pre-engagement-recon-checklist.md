---
title: Pre-Engagement External Recon Checklist — TEMPLATE
type: template
version: 1.0
tags: [template, recon, osint, pre-qualification, external]
---

# Pre-Engagement External Recon Checklist — TEMPLATE

> Remote, **passive/authorized-only** external pass done **before you drive**. Purpose: pre-qualify the
> client, size the engagement, and capture external-surface evidence cheaply. **Stay passive** unless
> the RoE authorizes active external scanning — passive OSINT of public data needs no authorization;
> active probing of client IPs does. Everything captured is hashed + logged like any evidence.

Engagement: `[client / SOW#]`  ·  Assessor: `[name]`  ·  Date: `[UTC/local]`  ·  Auth level: `[passive / active-authorized]`

---

## Scope inputs (from RoE §3)
- Domains: `[…]`  · External IP ranges: `[…]`  · Known cloud tenants: `[…]`

## A. Passive OSINT (no authorization needed — public data only)

| # | Check | Tool / source | Evidence `E:` | Result |
|---|-------|---------------|---------------|--------|
| A1 | Public IP / ASN footprint | WHOIS, BGP, `[bgp.he.net]` | ranges, ASN | |
| A2 | Subdomains & DNS | crt.sh, subfinder (passive), amass (passive) | subdomain list | |
| A3 | Certificate hygiene (expired, weak, wildcard sprawl) | crt.sh, censys | cert findings | |
| A4 | Exposed services (historical scan data) | **Shodan / Censys** (their DB, not you touching target) | service list + screenshots | |
| A5 | Email/breach exposure of staff | HIBP, dehashed `[if licensed]` | breached-account count | |
| A6 | Leaked creds / paste exposure | passive sources | notes | |
| A7 | Public docs / metadata leakage | Google dorks (`site:` `filetype:`) | doc list | |
| A8 | GitHub / public repo leakage (keys, configs) | code search | findings | |
| A9 | Cloud storage exposure (open S3/blob) | passive enum | findings | |
| A10 | Company / parent / insurer context | LinkedIn, news, US parent filings | notes | |

## B. Active external (ONLY if RoE authorizes; from your declared source IP)

| # | Check | Tool | Evidence `E:` | Result |
|---|-------|------|---------------|--------|
| B1 | Live host / port discovery on authorized ranges | nmap / rustscan→nmap | scan output + cmdline | |
| B2 | Service/version fingerprint | nmap -sV | version evidence | |
| B3 | Exposed remote access (RDP 3389, VPN, SSH 22, SMB 445) | nmap | port evidence | |
| B4 | Web app surface (login portals, admin panels) | httpx / manual | URL list + screenshots | |
| B5 | Obvious misconfig (open dirs, default pages, TLS issues) | nikto (light) / testssl | findings | |

> Do **not** exploit at this stage. Discovery only. Vulnerabilities get *demonstrated* on-site under
> the RoE, safely.

---

## Pre-qualification rollup (decides the drive)

- External surface risk: `[low / med / high]`
- Exposed remote access without evident MFA: `[y/n]` → **insurance wedge**
- Immediate red flags: `[…]`
- Recommended on-site scope/duration: `[…]`
- Fixed-fee first-look justified? `[y/n + rationale]`

Feed confirmed external findings into checklist item **D4** of `02-onsite-assessment-checklist.md`
and into the report's external-surface section.

---
title: On-Site Assessment Checklist — TEMPLATE
type: template
version: 1.0
tags: [template, checklist, cis, nist-csf, hipaa, insurance, ot]
---

# On-Site Assessment Checklist — TEMPLATE

> The on-site evidence-gathering pass. Each item = **what to verify**, **how to get auditable
> evidence**, and the **framework mapping**. Default to **assessment / read-only**; anything intrusive
> requires §4 RoE sign-off. **Every evidence item: capture → SHA-256 → log in custody appendix.**
> `E:` = evidence to capture. Mark ✅ pass / ❌ gap / ⚠️ partial / N/A.

Engagement: `[client / SOW#]`  ·  Assessor: `[name]`  ·  Date: `[UTC/local]`

---

## A. Identify & Govern (NIST CSF: GV, ID)

| # | Check | How / evidence | Framework | Result |
|---|-------|----------------|-----------|--------|
| A1 | Asset inventory exists & current | Request inventory; spot-verify 5 assets. `E:` inventory export + photos | CIS 1, NIST ID.AM | |
| A2 | Software inventory / unauthorized SW | Sample endpoints. `E:` installed-SW list | CIS 2 | |
| A3 | Data classification & where PHI/PII/IP lives | Interview + walk-through. `E:` data-flow notes | HIPAA §164.308, CSF ID.AM-07 | |
| A4 | Security policies exist (AUP, IR, backup) | Request docs. `E:` policy PDFs + dates | CIS 14/17, CSF GV | |
| A5 | Named security owner / MSP contract | Interview. `E:` org chart / MSP SLA | CSF GV.RR | |

## B. Protect — Access & Identity (NIST CSF: PR.AA)

| # | Check | How / evidence | Framework | Result |
|---|-------|----------------|-----------|--------|
| B1 | **MFA on all remote access** (VPN, RDP, webmail, cloud admin) | Test login flow (authorized). `E:` screenshot of prompt / absence | CIS 6.3-6.5, **cyber-insurance ⚑** | |
| B2 | No shared/default admin creds | AD review / device check. `E:` PingCastle output, device banner | CIS 5, 4.7 | |
| B3 | Unique accounts, least privilege, offboarding | AD dump: stale/privileged accounts. `E:` account report | CIS 5/6, HIPAA §164.312(a) | |
| B4 | Password policy / no reuse | GPO export. `E:` policy screenshot | CIS 5.2 | |
| B5 | Local admin rights on workstations | Sample. `E:` whoami/groups | CIS 4.7 | |

## C. Protect — Endpoints, Config, Patch (NIST CSF: PR.PS)

| # | Check | How / evidence | Framework | Result |
|---|-------|----------------|-----------|--------|
| C1 | **EDR/AV deployed & current** everywhere | Console + sample. `E:` coverage screenshot | CIS 10, **cyber-insurance ⚑** | |
| C2 | Patch level (OS + key apps + firmware) | Authenticated vuln scan (Nessus). `E:` scan report | CIS 7, CSF ID.RA | |
| C3 | Secure baseline / hardening | CIS-CAT or manual sample. `E:` config export | CIS 4 | |
| C4 | Legacy/EOL systems (Win7/2008/XP on floor) | Nmap OS detect + walk. `E:` scan + photos | CIS 4, CSF ID.RA | |
| C5 | Removable media / USB policy enforced | Test on a workstation. `E:` result | CIS 10.3 | |

## D. Protect — Network & Segmentation (NIST CSF: PR.IR) — the manufacturing money-finding

| # | Check | How / evidence | Framework | Result |
|---|-------|----------------|-----------|--------|
| D1 | **IT ↔ OT segmentation** (can you reach a PLC/HMI from IT/guest?) | Nmap from IT & guest vantage → OT range (**scan, do NOT exploit**). `E:` scan proving reachability/isolation | **IEC 62443**, CIS 12, CSF PR.IR-01 | |
| D2 | **Guest WiFi isolated** from corp/OT | Connect to guest, scan for corp/OT reachability. `E:` scan + SSID | CIS 12 | |
| D3 | Firewall rules / flat network | Rule review or inference from scan. `E:` ruleset / topology | CIS 12/13 | |
| D4 | External attack surface (from recon) | Cross-ref `01-pre-engagement-recon`. `E:` exposed-services list | CIS 12, CSF ID.RA | |
| D5 | Wireless: rogue APs, WPA2-PSK on corp | Wireless survey (Kismet). `E:` AP list + encryption | CIS 12 | |
| D6 | Exposed mgmt (RDP/SSH/SMB/Telnet) internal/external | Nmap. `E:` port/service evidence | CIS 4/12 | |

## E. Protect — Data & Backup (NIST CSF: PR.DS, RC.RP)

| # | Check | How / evidence | Framework | Result |
|---|-------|----------------|-----------|--------|
| E1 | **Backups exist, tested, ≥1 offline/immutable** | Verify + request restore test log. `E:` backup config + test evidence | CIS 11, **cyber-insurance ⚑** | |
| E2 | Encryption at rest (laptops, servers, PHI) | Check BitLocker/LUKS. `E:` status output | CIS 3, HIPAA §164.312(a)(2)(iv) | |
| E3 | Encryption in transit (TLS, no plaintext mgmt) | Recon + capture. `E:` protocol evidence | CIS 3, HIPAA §164.312(e) | |

## F. Detect & Respond (NIST CSF: DE, RS)

| # | Check | How / evidence | Framework | Result |
|---|-------|----------------|-----------|--------|
| F1 | Central logging / SIEM (e.g. [[wazuh]]) | Interview + console. `E:` screenshot | CIS 8, CSF DE.CM | |
| F2 | Log retention adequate | Config. `E:` retention setting | CIS 8.10 | |
| F3 | Incident response plan + contacts | Request IR plan. `E:` doc + last-tested date | CIS 17, CSF RS, **cyber-insurance ⚑** | |
| F4 | Someone actually watches alerts | Interview MSP/SOC. `E:` notes | CSF DE.CM | |

## G. Supply-chain / regulatory overlay (if applicable)

| # | Check | Framework | Result |
|---|-------|-----------|--------|
| G1 | US DoD supply chain? → NIST 800-171 / CMMC gap | 800-171 / CMMC | |
| G2 | PHI present? → HIPAA Security Rule full mapping | HIPAA | |
| G3 | US customer TPRM / vendor-security questionnaire on file | client-specific | |

---

## On-site logistics
- [ ] Announce presence + source IP/MAC to client contact (per RoE §5)
- [ ] Physical security note: badge/tailgating, server-room access, clean-desk (photos w/ permission)
- [ ] Interview: IT lead, plant/ops manager, MSP (if any)
- [ ] All captures hashed + logged before leaving site
- [ ] Debrief client contact on any **critical/imminent** finding immediately (RoE stop conditions)

## Rollup for report
Count gaps by CIS IG1 coverage and by CSF function; flag every item marked **⚑ (cyber-insurance)** —
those are the escalation/justification wedge. Feed into `03-findings-report-TEMPLATE.md`.

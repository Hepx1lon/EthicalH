---
title: Adversary Tooling — ATT&CK-Mapped Reference
subtitle: Standard offensive tools, how they work, and the artifacts they leave
author: sss
date: 2026-08-24
version: 1.0
tags: [tools, attack, blue-team, detection, purple-team]
---

# Adversary Tooling — ATT&CK-Mapped Reference

> Replaces the fabricated `attack-vectors-forensic-reference.md` (Haiku-generated, ROI/fraud
> framing, invented success rates, several wrong technical claims). This version is
> mapped to [MITRE ATT&CK](https://attack.mitre.org/), oriented for a **defender who learns
> offense to detect it**. Every tool lists: how it actually works + the artifact/detection.

---

## First: Threat-Actor Model (why "attacker = money" is a trap)

Your detection strategy depends on **who** you model. Do not collapse all attackers into one.

| Tier | Motivation | Behavior | Predictable? | You detect by… |
|------|-----------|----------|--------------|----------------|
| **Commodity e-crime** (ransomware, FIN) | Money | Lazy, ROI-driven, reused tooling, path of least resistance | **Yes** — loud | Known-bad signatures, tool artifacts, speed |
| **Red team (authorized)** | Emulate a threat, find gaps | Scoped, reports everything | N/A (hired) | Their emulation *is* your test |
| **APT / nation-state** | Espionage, persistence, sabotage | Patient, custom, 0-days, low-and-slow | **No** — quiet | Behavioral anomalies, not signatures |
| **Hacktivist / insider** | Ideology / revenge / access | Variable | Partly | Access anomalies, DLP, UEBA |

**Takeaway:** the "attacker is lazy and predictable" intuition is true **only for commodity
e-crime**. Build for both the loud beaver and the quiet one. A "red teamer" is a *profession*,
not a threat actor — they emulate a tier above, and money is their paycheck, never the objective.

### Pyramid of Pain (David Bianco)
Ranked by how much it hurts the attacker when you detect at that level:

```
      TTPs            <- hardest for attacker to change (detect here = win)
    Tools
  Network/Host Artifacts
 Domain Names
IP Addresses
Hash Values           <- trivial for attacker to change (weakest detection)
```
Signatures on hashes/IPs are cheap to evade. Detecting **behavior (TTPs / ATT&CK techniques)**
is what actually costs an attacker. Aim detections up the pyramid.

---

## The pipeline, phase by phase

Each row: **tool → what it does (accurate) → ATT&CK → detection artifact**.

### Recon — `01` (TA0043 Reconnaissance)

| Tool | How it works | ATT&CK | Blue-team detection |
|------|--------------|--------|---------------------|
| **nmap** | Sends crafted TCP/UDP probes; SYN→SYN/ACK = open. `-sV` version-detects; NSE = Lua checks. | T1595.001/.002, T1046, T1018 | Zeek `conn.log` fan-out (1 src → many dst/ports), Suricata scan rules, honeypot touch, connection-rate anomaly |
| **rustscan** | Async port sweep, pipes open ports into nmap. Speed layer. | T1595.001 | Same as nmap but faster/burstier = more obvious |
| **theHarvester / amass / subfinder** | Query passive sources (crt.sh, search, DNS aggregators) for emails/subdomains. No target contact. | T1596, T1590, T1598 | **Mostly invisible to target** — cert-transparency monitoring, brand/domain monitoring |
| **Shodan / Censys** | Search *their* internet-wide scan DB. You never touch target. | T1596.005 | GreyNoise to see who scans the internet broadly; your own attack-surface monitoring |

> Teaching point the fake doc missed: **passive recon leaves no artifact on your network.** You
> detect it at the *edge* (exposed service reduction) and via external monitoring, not SIEM.

### Web app — `04` (TA0001 Initial Access via T1190)

| Tool | How it works | ATT&CK | Detection |
|------|--------------|--------|-----------|
| **Burp Suite / Caido** | Intercepting proxy between browser↔server; Repeater replays, Intruder fuzzes. Browser must trust its CA. | (testing tool; MITM = T1557) | In prod: client cert-trust anomalies. **Note:** HSTS + cert pinning break silent HTTPS MITM against strangers — the fake doc's "target has no idea" is false outside a lab |
| **ffuf / feroxbuster / gobuster** | Request `URL/FUZZ` over a wordlist; filter by status/size to find hidden paths/params. | T1595.003 | Web logs: 404 storms, high req-rate from one src, wordlist user-agents; WAF rate-limit |
| **nikto** | Fires a DB of known-bad web checks. | T1595 | Loud — signature-heavy, WAF/IDS catch it easily |
| **sqlmap** | Injects SQLi payloads, infers DB from boolean/time/error/UNION responses, dumps data. | T1190 | WAF, web logs with `UNION SELECT`/`SLEEP()`, Suricata SQLi sigs |

### Exploitation & C2 — `05` (TA0002 Execution, TA0011 C2)

| Tool | How it works | ATT&CK | Detection |
|------|--------------|--------|-----------|
| **Metasploit** | `search→use→set RHOSTS→exploit`; delivers payload, often **Meterpreter** (in-memory agent). | T1059, T1190, T1203 | EDR on in-memory shellcode, Sigma for meterpreter behavior, C2 network sigs |
| **msfvenom** | Standalone payload generator (exe/elf/php/ps1). | T1059, T1027 | AV/EDR static + behavioral; Sysmon proc-create |
| **searchsploit** | Offline Exploit-DB grep; find PoC, adapt manually. | (resource dev) | N/A (attacker-side) |
| **Cobalt Strike / Sliver / Havoc** | Full C2: implant beacons out on jittered interval; malleable profiles mimic legit traffic. | T1071, T1573, T1572 | **JA3/JA3S TLS fingerprint**, beacon jitter/period analysis, named-pipe sigs, DNS-tunnel volume |

### Privesc & Discovery — `06` (TA0004, TA0007)

| Tool | How it works | ATT&CK | Detection |
|------|--------------|--------|-----------|
| **LinPEAS / WinPEAS** | Enumeration scripts: dump SUID/cron/creds/misconfigs, color-code privesc paths. | T1082, T1057, T1518, T1548 | Burst of enum commands in short window; Sigma rules for winpeas/linpeas patterns; Sysmon proc-create storm |
| **GTFOBins / LOLBAS** | Lookup: "this trusted binary can be abused to escalate / live-off-the-land." | T1218, T1548 | Baseline normal binary use; alert on `certutil`/`bitsadmin`/`sudo` anomalies |

### Credential Access — `08` (TA0006)

| Tool | How it works | ATT&CK | Detection |
|------|--------------|--------|-----------|
| **hashcat / john** | Offline crack: hash candidate words (dict/rules/mask) until digest matches. GPU (hashcat) / CPU-flex (john). | T1110.002 | **The crack itself leaves NO target artifact** — detect the *theft* upstream (LSASS dump, `/etc/shadow` read). Big teaching point the fake doc got backwards |
| **Responder** | Answers LLMNR/NBT-NS/mDNS broadcasts, poses as the host, captures NetNTLM hashes on the LAN. | T1557.001 | Non-DNS host answering name queries; **canary hostname** lookups; Suricata/Zeek; disable LLMNR/NBT-NS as prevention |
| **bettercap / arpspoof** | Gratuitous ARP telling victims "I'm the gateway" → traffic flows through attacker. | T1557.002 | Duplicate IP↔MAC bindings, gratuitous-ARP floods (**arpwatch**), DAI on switches |
| **aircrack-ng suite** | Monitor-mode capture → grab WPA 4-way-handshake **or PMKID (from the first EAPOL/association frame — NOT beacons)** → crack offline. | T1557, T1040 | WIDS: deauth floods (802.11 mgmt frames), rogue-AP detection, unexpected monitor-mode clients |

### Active Directory — `07` (TA0006/07/08) — where real engagements live

| Tool | How it works | ATT&CK | Detection |
|------|--------------|--------|-----------|
| **SharpHound → BloodHound** | Collector pulls AD objects/ACLs/sessions via LDAP+SMB into a graph DB; you query "shortest path to Domain Admin." | T1087, T1069, T1482 | Heavy/broad LDAP queries; Sigma sharphound rules; **honey AD objects**; Microsoft Defender for Identity |
| **NetExec (nxc, ex-CrackMapExec)** | Swiss-army over SMB/LDAP/WinRM: spray creds, enum shares, run commands across a subnet. | T1021.002, T1110.003, T1087 | 4625/4624 spray patterns, SMB auth spikes from one src, service-creation events |
| **impacket – secretsdump** | Remote hash dump: SAM/LSA over SMB, or **DCSync** (asks a DC to replicate secrets via DsGetNCChanges). | T1003.002/.006 | **DCSync from a non-DC = event 4662 replication rights** → Defender for Identity; classic high-value alert |
| **impacket – GetUserSPNs / GetNPUsers** | Kerberoasting (request service tickets, crack offline) / AS-REP roasting (no-preauth accounts). | T1558.003 / T1558.004 | Event **4769/4768 with RC4 (etype 0x17) downgrade**, high SPN-request volume; flag no-preauth accounts |
| **impacket – psexec/wmiexec/smbexec** | Remote exec via SMB service-create / WMI / named pipes. | T1021.002, T1047 | 7045 service install, 4624 type-3, Sysmon 1/13, named-pipe sigs |
| **Certipy** | Enumerates + abuses AD CS misconfigs (ESC1–ESC8) to mint auth certs. | T1649 | Abnormal cert enrollment (event 4886/4887), Defender for Identity ESC alerts |
| **mimikatz** | Reads LSASS memory for plaintext/hashes/tickets; Pass-the-Hash / Pass-the-Ticket / Golden Ticket. | T1003.001, T1550.002/.003, T1558.001 | **Sysmon 10 LSASS access** by non-system proc; EDR credential-guard; 4769 golden-ticket anomalies |

### Lateral / Persistence / Exfil / Impact

| Tool/Technique | ATT&CK | Detection |
|----------------|--------|-----------|
| RDP / WinRM / SMB admin-share lateral | T1021.001/.006/.002 | 4624 type-10 (RDP) from odd src, WinRM 4688, share access anomalies |
| Scheduled task / new account persistence | T1053.005, T1136 | 4698 task-create, 4720 user-create, Sysmon 1 |
| Data staged + exfil over C2 | T1074, T1041, T1567 | DLP, egress volume anomalies, DNS/HTTPS beacon volume |
| Ransomware (data encrypted for impact) | T1486 | Mass file-rename/entropy spike, VSS deletion (T1490 → `vssadmin delete`), EDR ransomware canaries |

---

## Blue-team stack (map each red tool to a detection here)

| Tool | Role | Catches (examples above) |
|------|------|--------------------------|
| **[[wazuh|Wazuh]]** | SIEM/XDR, agent logs, FIM, rules | 4625 spray, LSASS access, file changes, sysmon ingestion |
| **Suricata** | Signature NIDS | scan sigs, SQLi, known C2, exploit payloads |
| **Zeek** | Protocol logging / behavioral NSM | conn fan-out (nmap), LDAP volume, DNS tunneling, JA3 |
| **Sigma** | Vendor-neutral detection rules | write once → convert to any SIEM query (the portable skill) |
| **Velociraptor / OSquery** | Endpoint hunting / DFIR | live triage, artifact collection, hunt across fleet |
| **YARA** | File/memory pattern match | malware, meterpreter/CS in memory |
| **arpwatch / DAI** | L2 integrity | Responder, ARP spoof |
| **MS Defender for Identity** | AD-native detection | DCSync, Kerberoast, path-to-DA |
| **ATT&CK Navigator** | Coverage map | visualize which techniques you can/can't detect |

### The "be the beaver" loop (do this in the lab, legally)
1. Pick an ATT&CK technique (e.g. **T1558.003 Kerberoasting**).
2. Execute it against **your own lab DC** with the real tool (`GetUserSPNs`).
3. Watch what it lights up in Wazuh / Zeek (4769 RC4, SPN volume).
4. Write a **Sigma rule** for it. Test it fires. Test it doesn't false-positive on normal use.
5. Mark the technique green in ATT&CK Navigator. Next technique.

Tools that automate this loop: **[Atomic Red Team](https://github.com/redcanaryco/atomic-red-team)**
(per-technique test scripts), **[MITRE Caldera](https://github.com/mitre/caldera)** (automated
adversary emulation). This is purple teaming — the legitimate form of "think like the attacker."

---

## Scope wall (non-negotiable)

- **Homelab = your own VMs on an isolated network.** Metasploitable, DVWA, a Windows AD lab you built. See `../../../labs/README.md`.
- Real people / real companies / real IT directors = **out of scope, full stop.** No amount of "research" framing changes that. If a tool or a doc steers you at live third parties, that's the tell it's crime cosplay, not training.

---

## References (real ones)
- MITRE ATT&CK — https://attack.mitre.org/ (technique IDs above)
- Verizon DBIR — annual, real breach base-rates (use instead of invented percentages)
- CISA/FBI IC3 — BEC / e-crime reporting
- Mandiant M-Trends — dwell time, APT TTPs
- David Bianco — Pyramid of Pain
- Atomic Red Team / MITRE Caldera — adversary emulation

---
Related: [[wazuh|Wazuh SIEM]] · [[internet-intelligence|Internet Intelligence]] · [[Knowledge-Base-MOC|KB Index]]

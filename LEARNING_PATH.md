# Ethical Hacking Learning Path

Ordered by fundamentals-first, then by usefulness-per-time-invested (ROI).
Calibrated for someone with IT/Linux background and basic security tool familiarity.

---

## How to Use This Path

- Phases are sequential — each builds on the previous
- Within each phase, items are ordered by ROI (highest first)
- Time estimates assume ~2-3 hours/day of focused practice
- Mark items `[x]` as you complete them
- Write a report for every machine/lab you complete (builds `14-reporting/` skills)
- Don't skip Phase 1 — methodology beats memorizing tools

---

## Phase 0: Setup & Foundation Check (Week 1)

**Goal:** Verify prerequisites, set up lab environment.

| # | Task | Dir | Time | Status |
|---|------|-----|------|--------|
| 0.1 | Run through `00-foundations/` checklist — fill gaps only | `00-foundations/` | 1-3 days | [ ] |
| 0.2 | Set up VirtualBox + Kali VM + Metasploitable 2 | `labs/` | 1 day | [ ] |
| 0.3 | Install SecLists: `sudo apt install seclists` | `resources/` | 10 min | [ ] |
| 0.4 | Decompress rockyou: `sudo gzip -d /usr/share/wordlists/rockyou.txt.gz` | `resources/` | 1 min | [ ] |
| 0.5 | Configure Burp Suite + FoxyProxy in browser | `04-web-application/burp-suite/` | 1 hour | [ ] |
| 0.6 | Bookmark: GTFOBins, LOLBAS, HackTricks, RevShells, PayloadsAllTheThings | `resources/bookmarks/` | 30 min | [ ] |

---

## Phase 1: Core Methodology (Weeks 2-8)

**Goal:** Build an end-to-end pentest methodology you can apply to any target.
**Milestone:** Pass eJPT certification.

### 1A. Scanning & Enumeration — THE Foundation (Weeks 2-4)
*Highest ROI skill. Every engagement starts here. Master this before anything else.*

| # | Task | Dir | Time | ROI |
|---|------|-----|------|-----|
| 1.1 | **Master Nmap** — all scan types, NSE scripts, output formats | `02-scanning/` | 1 week | +++++ |
| 1.2 | Learn Rustscan (fast scan → Nmap detail workflow) | `02-scanning/` | 2 hours | ++++ |
| 1.3 | Directory fuzzing with ffuf and feroxbuster | `02-scanning/web-enum/` | 1 day | ++++ |
| 1.4 | Service enumeration by port (SMB, LDAP, FTP, etc.) | `02-scanning/service-enum/` | 3 days | +++++ |
| 1.5 | Practice: TryHackMe "Nmap" + "Network Services 1 & 2" | — | 2 days | ++++ |
| 1.6 | Practice: Enumerate Metasploitable 2 end-to-end | `labs/` | 1 day | ++++ |

### 1B. Reconnaissance & OSINT (Weeks 4-5)
*Learn passive recon techniques before touching targets.*

| # | Task | Dir | Time | ROI |
|---|------|-----|------|-----|
| 1.7 | theHarvester + Shodan + crt.sh workflow | `01-recon/` | 2 days | ++++ |
| 1.8 | Subdomain enum: Amass + Subfinder pipeline | `01-recon/subdomain-enum/` | 1 day | +++ |
| 1.9 | Google dorking: `site:`, `inurl:`, `filetype:`, `intitle:` | `01-recon/passive-osint/` | 1 day | ++++ |
| 1.10 | DNS enumeration: zone transfers, record types | `01-recon/active-recon/` | 1 day | +++ |
| 1.11 | Practice: TryHackMe OSINT + Google Dorking rooms | — | 1 day | +++ |

### 1C. Exploitation Fundamentals (Weeks 5-7)
*Turn findings into access.*

| # | Task | Dir | Time | ROI |
|---|------|-----|------|-----|
| 1.12 | **Metasploit workflow**: search, use, set, exploit, sessions | `05-exploitation/metasploit/` | 4 days | +++++ |
| 1.13 | **Shell skills**: reverse shells, bind shells, TTY upgrade | `05-exploitation/shells/` | 2 days | +++++ |
| 1.14 | msfvenom payload generation (exe, elf, php, ps1) | `05-exploitation/payload-crafting/` | 1 day | ++++ |
| 1.15 | Searchsploit + manual PoC adaptation workflow | `03-vuln-analysis/` | 1 day | ++++ |
| 1.16 | Practice: Root 5 VulnHub/HTB easy machines | `labs/` | 5 days | +++++ |

### 1D. Password Attacks Basics (Week 7-8)
*Complements exploitation — frequently needed.*

| # | Task | Dir | Time | ROI |
|---|------|-----|------|-----|
| 1.17 | Hash identification (hashid, hash-identifier) | `08-password/` | 1 hour | +++ |
| 1.18 | Hashcat: dictionary, rules, mask attacks | `08-password/cracking/` | 2 days | ++++ |
| 1.19 | John the Ripper: diverse format cracking | `08-password/cracking/` | 1 day | +++ |
| 1.20 | Hydra: online brute force (SSH, HTTP, FTP) | `08-password/online-brute/` | 1 day | +++ |
| 1.21 | Practice: TryHackMe "Crack the Hash" + "Hydra" rooms | — | 1 day | +++ |

### Phase 1 Checkpoint
- [ ] Can enumerate a network end-to-end with Nmap
- [ ] Can fuzz web directories and enumerate services by port
- [ ] Can gain a shell via Metasploit and manual exploitation
- [ ] Can crack common hash types with Hashcat/John
- [ ] Have rooted 5+ machines independently
- [ ] **Optional: Take eJPT exam** (~$200, validates Phase 1)

---

## Phase 2: Web Application Mastery (Weeks 9-16)

**Goal:** Become dangerous against web targets. Highest frequency finding category.
**Milestone:** Complete all PortSwigger SQLi + XSS + SSRF labs.

| # | Task | Dir | Time | ROI |
|---|------|-----|------|-----|
| 2.1 | **Burp Suite deep dive**: Proxy, Repeater, Intruder, scope | `04-web/burp-suite/` | 3 days | +++++ |
| 2.2 | **PortSwigger Academy: SQL Injection** (all labs) | `04-web/sqli/` | 1 week | +++++ |
| 2.3 | **PortSwigger: Authentication vulnerabilities** | `04-web/auth-bypass/` | 3 days | +++++ |
| 2.4 | **PortSwigger: Access Control** (IDOR, BOLA) | `04-web/owasp-top10/` | 3 days | +++++ |
| 2.5 | **PortSwigger: XSS** (reflected, stored, DOM) | `04-web/xss/` | 4 days | ++++ |
| 2.6 | **PortSwigger: SSRF** | `04-web/ssrf/` | 2 days | ++++ |
| 2.7 | PortSwigger: Command Injection | `04-web/owasp-top10/` | 2 days | ++++ |
| 2.8 | PortSwigger: File Upload Vulnerabilities | `04-web/owasp-top10/` | 2 days | ++++ |
| 2.9 | PortSwigger: SSTI | `04-web/ssti/` | 2 days | +++ |
| 2.10 | PortSwigger: JWT attacks + OAuth | `04-web/api-security/` | 3 days | +++ |
| 2.11 | SQLMap mastery: tamper scripts, techniques, WAF bypass | `04-web/sqli/` | 2 days | +++ |
| 2.12 | API testing: Postman, endpoint discovery, auth flaws | `04-web/api-security/` | 3 days | ++++ |
| 2.13 | Practice: 10 web-focused HTB machines | — | 2 weeks | +++++ |

### Phase 2 Checkpoint
- [ ] Can test for OWASP Top 10 manually through Burp Suite
- [ ] Completed SQLi, XSS, SSRF labs on PortSwigger
- [ ] Can identify and exploit auth/access control flaws
- [ ] Can test APIs for common vulnerabilities
- [ ] **Optional: Take PJPT exam** (~$30, quick win)

---

## Phase 3: Post-Exploitation & Privilege Escalation (Weeks 17-22)

**Goal:** Turn initial access into full compromise. Learn to move through networks.
**Milestone:** Pass PNPT certification.

### 3A. Linux Privilege Escalation (Weeks 17-18)

| # | Task | Dir | Time | ROI |
|---|------|-----|------|-----|
| 3.1 | LinPEAS + manual privesc checklist workflow | `06-post-ex/linux-privesc/` | 2 days | +++++ |
| 3.2 | SUID/SGID exploitation + GTFOBins | `06-post-ex/linux-privesc/` | 2 days | +++++ |
| 3.3 | Cron job exploitation + path hijacking | `06-post-ex/linux-privesc/` | 1 day | ++++ |
| 3.4 | Kernel exploits + capabilities abuse | `06-post-ex/linux-privesc/` | 2 days | +++ |
| 3.5 | Practice: TryHackMe "Linux PrivEsc" room | — | 2 days | ++++ |
| 3.6 | Practice: 5 HTB machines focused on Linux privesc | — | 5 days | ++++ |

### 3B. Windows Privilege Escalation (Weeks 19-20)

| # | Task | Dir | Time | ROI |
|---|------|-----|------|-----|
| 3.7 | WinPEAS + manual privesc checklist workflow | `06-post-ex/windows-privesc/` | 2 days | +++++ |
| 3.8 | Token impersonation (SeImpersonate → Potato attacks) | `06-post-ex/windows-privesc/` | 2 days | +++++ |
| 3.9 | Service misconfigurations + unquoted paths | `06-post-ex/windows-privesc/` | 2 days | ++++ |
| 3.10 | LOLBAS + AlwaysInstallElevated + stored creds | `06-post-ex/windows-privesc/` | 2 days | ++++ |
| 3.11 | Practice: TryHackMe "Windows PrivEsc" room | — | 2 days | ++++ |

### 3C. Pivoting & Lateral Movement (Weeks 21-22)

| # | Task | Dir | Time | ROI |
|---|------|-----|------|-----|
| 3.12 | Chisel + Ligolo-ng tunneling | `06-post-ex/tunneling/` | 3 days | ++++ |
| 3.13 | Proxychains configuration + usage | `06-post-ex/tunneling/` | 1 day | ++++ |
| 3.14 | SSH tunneling: local, remote, dynamic forwarding | `06-post-ex/tunneling/` | 1 day | +++ |
| 3.15 | Practice: Multi-machine HTB boxes or Pro Labs | — | 1 week | +++++ |

### Phase 3 Checkpoint
- [ ] Can escalate privileges on both Linux and Windows
- [ ] Can pivot through compromised hosts to reach internal networks
- [ ] Can chain initial access → privesc → lateral movement
- [ ] Have written professional reports for practice engagements
- [ ] **Recommended: Take PNPT exam** (~$400, validates methodology + reporting)

---

## Phase 4: Active Directory Domination (Weeks 23-32)

**Goal:** Master the most common enterprise attack surface.
**Milestone:** Pass CRTP certification. Begin CPTS preparation.

### 4A. AD Lab Setup (Week 23)

| # | Task | Dir | Time | ROI |
|---|------|-----|------|-----|
| 4.1 | Build AD lab: DC + 2 workstations + misconfigs | `labs/ad-lab/` | 2-3 days | +++++ |

### 4B. AD Enumeration & Initial Access (Weeks 24-26)

| # | Task | Dir | Time | ROI |
|---|------|-----|------|-----|
| 4.2 | **BloodHound + SharpHound**: collection + path analysis | `07-ad/enumeration/` | 4 days | +++++ |
| 4.3 | **Responder**: LLMNR/NBT-NS poisoning + hash capture | `07-ad/enumeration/` | 2 days | +++++ |
| 4.4 | **NetExec**: SMB/LDAP enum + password spraying | `07-ad/enumeration/` | 3 days | +++++ |
| 4.5 | Kerbrute: user enumeration + spraying | `07-ad/kerberos/` | 1 day | ++++ |
| 4.6 | AS-REP Roasting: GetNPUsers.py | `07-ad/kerberos/` | 1 day | ++++ |
| 4.7 | Kerberoasting: GetUserSPNs.py | `07-ad/kerberos/` | 1 day | +++++ |

### 4C. AD Exploitation & Escalation (Weeks 27-30)

| # | Task | Dir | Time | ROI |
|---|------|-----|------|-----|
| 4.8 | **Impacket suite**: psexec, secretsdump, ntlmrelayx | `07-ad/lateral-movement/` | 1 week | +++++ |
| 4.9 | **Mimikatz**: credential dumping, PtH, PtT | `07-ad/lateral-movement/` | 3 days | +++++ |
| 4.10 | **Rubeus**: Kerberos ticket manipulation | `07-ad/kerberos/` | 3 days | ++++ |
| 4.11 | **Certipy**: ADCS enumeration + ESC1-ESC8 exploitation | `07-ad/adcs/` | 4 days | +++++ |
| 4.12 | ACL abuse: GenericAll, WriteDACL, ForceChangePassword | `07-ad/domain-escalation/` | 3 days | ++++ |
| 4.13 | DCSync + Golden/Silver Ticket attacks | `07-ad/domain-escalation/` | 3 days | ++++ |
| 4.14 | NTLM relay: ntlmrelayx + PetitPotam/Coercer | `07-ad/lateral-movement/` | 3 days | ++++ |

### 4D. Practice & Certification (Weeks 31-32)

| # | Task | Dir | Time | ROI |
|---|------|-----|------|-----|
| 4.15 | TCM Practical AD course (or CRTP course) | — | 1 week | +++++ |
| 4.16 | HTB Pro Lab: Offshore or RastaLabs | — | 1-2 weeks | +++++ |
| 4.17 | **Take CRTP exam** ($249, best AD cert for the price) | — | — | +++++ |

### Phase 4 Checkpoint
- [ ] Can enumerate AD with BloodHound and identify attack paths
- [ ] Can perform Kerberoasting, AS-REP roasting, ADCS attacks
- [ ] Can move laterally via PtH, PsExec, WinRM
- [ ] Can escalate to Domain Admin via multiple paths
- [ ] Passed CRTP (or equivalent skill demonstration)

---

## Phase 5: Certification Push & Consolidation (Weeks 33-44)

**Goal:** Validate skills with industry-recognized certifications.

### 5A. CPTS (Weeks 33-40)

| # | Task | Dir | Time | ROI |
|---|------|-----|------|-----|
| 5.1 | Complete HTB Academy 28-module CPTS path | All dirs | 8 weeks | +++++ |
| 5.2 | Complete every module skill assessment | All dirs | Included | +++++ |
| 5.3 | **Take CPTS exam** (10-day enterprise network) | — | 10 days | +++++ |

### 5B. OSCP+ (Weeks 41-52+)

| # | Task | Dir | Time | ROI |
|---|------|-----|------|-----|
| 5.4 | Purchase PEN-200 (90-day lab) | — | — | +++++ |
| 5.5 | Complete all PEN-200 lab machines | All dirs | 8-10 weeks | +++++ |
| 5.6 | Practice 24-hour exam simulations | — | 2-3 weekends | +++++ |
| 5.7 | **Take OSCP+ exam** | — | 48 hours | +++++ |

---

## Phase 6: Specialization (Ongoing)

Choose 1-2 based on career direction. Each is ~4-8 weeks of focused study.

| Specialization | Dirs | Key Certs | Market Demand |
|----------------|------|-----------|---------------|
| **Cloud Pentesting** | `11-cloud-container/` | AWS Security Specialty | Very High |
| **AI/LLM Security** | `13-ai-security/` | None yet (emerging) | Highest growth |
| **Red Teaming** | `10-social-eng/` + C2 study | CRTE, OSEP | High |
| **Web/API/Bug Bounty** | `04-web-application/` | CBBH | High |
| **Forensics/IR** | `12-forensics-reversing/` | GCFE, GCIH | Stable |
| **Wireless** | `09-wireless-network/` | OSWP | Niche |

---

## Tool Mastery Priority (ROI Ranked)

These are the tools that give you the most capability per hour invested:

| Rank | Tool | Why | Hours to Proficiency |
|------|------|-----|---------------------|
| 1 | **Nmap** | Used in every single engagement, period | 8-12 |
| 2 | **Burp Suite** | Essential for all web testing | 15-20 |
| 3 | **BloodHound** | AD attack paths; transforms AD pentesting | 8-10 |
| 4 | **Impacket** | Swiss army knife for AD/Windows protocols | 10-15 |
| 5 | **Metasploit** | Exploitation framework; sessions, pivoting | 10-15 |
| 6 | **NetExec** | AD enum + credential validation at scale | 4-6 |
| 7 | **ffuf/feroxbuster** | Web fuzzing; fast, flexible | 3-4 |
| 8 | **Hashcat** | Offline password cracking | 4-6 |
| 9 | **LinPEAS/WinPEAS** | Post-exploitation enumeration | 2-3 |
| 10 | **Certipy** | ADCS exploitation (trending) | 4-6 |
| 11 | **Responder** | LLMNR/NBT-NS poisoning (quick wins) | 2-3 |
| 12 | **Chisel/Ligolo-ng** | Pivoting/tunneling | 3-4 |
| 13 | **SQLMap** | SQL injection automation | 3-4 |
| 14 | **Nuclei** | Template-based vuln scanning | 3-4 |
| 15 | **Rubeus** | Kerberos attacks | 4-6 |

---

## Platform Study Order

| Order | Platform | Phase | Cost |
|-------|----------|-------|------|
| 1 | TryHackMe (Jr Pentester path) | 1 | Free/$14mo |
| 2 | PortSwigger Web Security Academy | 2 | Free |
| 3 | HackTheBox (Starting Point → Easy → Medium) | 1-4 | Free/$14mo |
| 4 | VulnHub (offline practice) | 1-3 | Free |
| 5 | HTB Academy (CPTS path) | 5 | ~$490/yr |
| 6 | PicoCTF (fill gaps in RE/forensics/crypto) | Any | Free |
| 7 | CloudGoat / flAWS.cloud | 6 | Free |

---

## Certification Roadmap (Recommended Order)

```
Month 2:   eJPT .............. $200  (validates fundamentals)
Month 5:   PJPT .............. $30   (quick win, AD intro)
Month 6:   PNPT .............. $400  (methodology + reporting)
Month 8:   CRTP .............. $249  (AD specialization)
Month 10:  CPTS .............. $700  (deepest technical breadth)
Month 12+: OSCP+ ............. $1500 (industry gold standard)
                               ─────
                       Total: ~$2,880 for the complete set
```

---

## Weekly Routine (Recommended)

| Day | Focus | Activity |
|-----|-------|----------|
| Mon-Tue | **Structured learning** | Current phase coursework/labs |
| Wed | **Tool practice** | Deep-dive one tool from priority list |
| Thu-Fri | **CTF/Machine practice** | HTB machine, TryHackMe room, or VulnHub VM |
| Sat | **Report writing** | Write up the week's machine(s) professionally |
| Sun | **Review + OSINT** | Review notes, read writeups, passive recon practice |

---

## Progress Tracking

Update this section as you advance:

- [ ] Phase 0 complete (lab setup)
- [ ] Phase 1 complete (core methodology)
- [ ] Phase 2 complete (web application mastery)
- [ ] Phase 3 complete (post-exploitation)
- [ ] Phase 4 complete (Active Directory)
- [ ] Phase 5A complete (CPTS)
- [ ] Phase 5B complete (OSCP+)
- [ ] Phase 6 specialization chosen: ________________

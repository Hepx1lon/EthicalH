---
title: Compliance Audit Kit — On-Demand Security Assessment Operating Kit
subtitle: Probe like a pentester, deliver testimony-grade evidence
author: sss
date: 2026-08-24
version: 1.0
tags: [business, audit, compliance, engagement, nearshoring, report]
---

# Compliance Audit Kit

Operating kit for the **on-demand nearshoring security-assurance** model: a US-facing
manufacturer (or their parent / insurer / counsel) requests a security compliance check →
you deploy locally and fast → you **probe like a pentester** → you convert the evidence into
**four testimony-grade artifacts** → the client (or their insurer/US counsel) owns the
escalation decision.

> **Positioning:** you are the *neutral, fast, local first-look*. Your differentiator is not
> exploitation depth — it is **defensible, framework-mapped, court/insurer-grade documentation**
> backed by real forensic/expert-witness discipline. Lead with the report, not the shell.

---

## ⚠️ Not legal advice

These are **operating templates**, not legal instruments. The authorization / Rules-of-Engagement
template touches **both US and Mexican law** (LFPDPPP, HIPAA, cross-border data transfer, computer-
misuse statutes, contract & liability). **Have qualified US + MX counsel review and localize the
legal templates before first use.** Carry your own **professional liability / E&O insurance**.
Nothing here substitutes for a signed Master Services Agreement + per-engagement authorization.

---

## The pipeline

```
[1] Intake / call            -> scope the ask, qualify the client
      |
[2] MSA + SOW + RoE          -> 00-rules-of-engagement-TEMPLATE.md   (SIGNED before any access)
      |
[3] Pre-engagement recon     -> 01-pre-engagement-recon-checklist.md (remote, passive, pre-qualify)
      |
[4] On-site probe            -> 02-onsite-assessment-checklist.md    (evidence gathering, framework-mapped)
      |
[5] Findings report          -> 03-findings-report-TEMPLATE.md       (court/insurer-grade deliverable)
      |
[6] Escalation decision       -> CLIENT owns it (not you). You hand off; you do not upsell the deep test.
```

Each artifact feeds the next: the RoE defines scope → recon pre-qualifies and captures external
evidence → the on-site checklist gathers on-prem evidence mapped to frameworks → the report packages
all of it defensibly.

---

## Framework spine

Every finding maps to what US risk / legal / insurance audiences already recognize:

| Framework | Use | When |
|-----------|-----|------|
| **CIS Controls v8 — IG1** | The ~56 basic safeguards = the first-look scope checklist | Every engagement |
| **NIST CSF 2.0** | Executive lingua franca; frame gaps by function (GV/ID/PR/DE/RS/RC) | Every report |
| **Cyber-insurance control set** | MFA, EDR, offline backups, patched remote access — the *buying trigger* | Wedge / justification |
| **HIPAA Security Rule** | PHI-adjacent clients (medical device, pharma) | If PHI in scope |
| **OT/IT segmentation (IEC 62443 aware)** | Is the plant floor isolated from IT/guest? The scary manufacturing finding | Any nave with production |
| **NIST 800-171 / CMMC** | US DoD supply chain (aerospace/automotive — common in Apodaca/MTY) | Supply-chain clients |

> Note: ATT&CK is a *detection* framework and lives in the skills vault
> ([[adversary-tooling-attack-mapped]]). For **audit/assurance** selling, the spine above is what
> the buyer understands and pays for.

---

## Evidence discipline (your court-grade edge — do not skip)

This is what separates you from the cheap local competition. Every artifact must be defensible if
it lands in front of a US insurer's adjuster or a US court.

- **Authorization first.** No probe without a signed RoE naming the assets, the window, and the
  permitted intensity. Keep the signed copy with the evidence.
- **Chain of custody.** Log every evidence item: what, when (UTC + local), where (asset/IP), how
  captured, by whom, hash. Use the appendix in the report template.
- **Hash everything.** `sha256sum` every capture (pcap, config export, screenshot, scan output) at
  collection time. Record the hash in the custody log. Re-verify before delivery.
- **Timestamp + attribute.** Screenshots include a visible clock/host where possible. Scans keep raw
  tool output + command line + operator.
- **Minimize + protect sensitive data.** PHI/PII/trade-secret material: capture only what proves the
  finding, encrypt at rest, note LFPDPPP + HIPAA handling in the RoE. Never exfiltrate to personal
  storage.
- **Read-only / assessment-first.** Default to config review, external surface, and passive capture.
  Active exploitation only if explicitly authorized in the RoE — and **never on production OT / a
  running line.** A finding ("exposed RDP + default creds against CIS IG1") is worth more than a pwn
  and carries none of the risk.
- **Reproducibility.** Anyone competent should be able to re-run your steps and reach the same finding.

---

## Anti-extortion structure (design it in, say it out loud)

Your "find something → they escalate" model can *smell* like a protection racket if framed wrong.
Neutralize it structurally:

- **Fixed price, fixed scope first-look.** You are paid the *same* regardless of what you find →
  zero incentive to inflate. State this in the SOW.
- **Neutral, framework-anchored findings.** You report gaps against CIS/NIST/insurance requirements,
  objectively. You never say "pay me or else."
- **Client owns escalation.** You are the first-pass. The client (or their insurer / US counsel)
  decides whether to escalate. You do **not** perform the expensive deep test yourself — you hand off.
- **Separation of roles.** First-look assessor ≠ remediation vendor ≠ deep-test firm. Keep them
  separate to preserve neutrality and credibility.

---

## Channel

- **Nave industrial manager** → access + volume (offer "on-demand security auditor" as a tenant amenity).
- **US parent's risk / legal / insurer** → budget + decision (your expert-witness credibility lets you
  speak to them directly). Productize as a **"Nearshoring Security Baseline / Cyber-Insurance
  Readiness Assessment"** — fixed scope, fixed price, framework-mapped report — repeatable across a park.

---

## Files

| File | Artifact | Phase |
|------|----------|-------|
| `templates/00-rules-of-engagement-TEMPLATE.md` | Authorization / Scope / RoE | Pre-engagement (signed) |
| `templates/01-pre-engagement-recon-checklist.md` | Remote external pre-qualification | Before the drive |
| `templates/02-onsite-assessment-checklist.md` | On-site evidence gathering (framework-mapped) | On-site |
| `templates/03-findings-report-TEMPLATE.md` | Court/insurer-grade deliverable | Delivery |

### Tooling

The templates are the *what*; these make the pipeline actually runnable and keep the evidence
discipline above from depending on anyone's diligence at 6pm on a client site.

| Script | Does |
|--------|------|
| `new-engagement.sh "Client Name" [assessor]` | Scaffolds `engagements/<slug>-<date>/` with the five pipeline stages, copies each template into the stage that owns it, pre-fills client/assessor/date, opens `custody.csv` |
| `bin/evidence-add.sh <file> <asset> "<desc>"` | Hashes the artifact at collection time, stamps UTC + local, records operator, stores a read-only copy under an `E-NNN` id, appends the custody row |
| `bin/evidence-verify.sh` | Re-hashes the whole set against `custody.csv`; reports mismatched, missing, and **unlogged** artifacts; exits non-zero if any fail |
| `bin/report-pdf.sh` | Builds the client PDF (title page, CONFIDENTIAL banner, page N of M) — **runs verification first and refuses to build on a broken chain of custody** |

```bash
./compliance-audit-kit/new-engagement.sh "Acme Nearshoring SA de CV"
cd engagements/acme-nearshoring-sa-de-cv-<date>
# ... signed RoE, then probe ...
../../compliance-audit-kit/bin/evidence-add.sh nmap.txt 10.0.0.5 "external surface scan"
../../compliance-audit-kit/bin/report-pdf.sh          # verifies, then builds
```

Both evidence scripts locate the engagement by walking up from `$PWD`, so inside an engagement
directory the `-e` flag is optional.

`engagements/` is **gitignored** — client data never enters this repository's history.

Toolchain for the recon and on-site stages installs via `SKIP_APT=1 ./labs/setup.sh` (section 8:
subfinder, httpx, amass, testssl.sh — read-only assessment tools, no exploitation stack). PDF output
additionally needs `sudo apt install -y pandoc texlive-xetex`.

---
Related: [[adversary-tooling-attack-mapped|Adversary Tooling (skills vault)]] · [[Knowledge-Base-MOC|KB Index]] · [[index|Vault Index]]

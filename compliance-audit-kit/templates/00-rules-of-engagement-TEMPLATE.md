---
title: Rules of Engagement & Authorization — TEMPLATE
type: template
version: 1.0
tags: [template, authorization, roe, legal, scope]
---

# Rules of Engagement & Authorization to Test — TEMPLATE

> **⚠️ Have qualified US + MX counsel review and localize before use.** This is an operating
> template, not a legal instrument. It assumes a signed **Master Services Agreement (MSA)** already
> governs the relationship; this document is the **per-engagement authorization + scope + RoE** that
> attaches to a **Statement of Work (SOW)**. Fill every `[bracket]`. Nothing is probed until this is
> signed by someone with authority to authorize testing of the named assets.

---

## 1. Parties

| Role | Detail |
|------|--------|
| Client (legal entity) | `[Company legal name, RFC/EIN]` |
| Client authorizing signer | `[Name, title]` — must have authority over the assets |
| US parent / affiliate (if any) | `[Name]` |
| Assessor | `[Your legal name / entity, RFC]` |
| Assessor E&O / liability policy | `[Carrier, policy #, limits]` |
| Effective date | `[date]` |
| MSA reference | `[MSA #, date]` |
| SOW reference | `[SOW #, date]` |

## 2. Engagement type & intensity

- [ ] **Passive assessment only** (config review, external OSINT, documentation review, interviews)
- [ ] **Active non-intrusive** (authenticated scanning, network mapping, wireless survey)
- [ ] **Active intrusive** (limited exploitation of *explicitly listed* assets) — **requires per-asset sign-off in §4**

**Hard safety constraints (non-negotiable unless struck out and initialed by both parties):**
- No exploitation, DoS, or disruptive testing against **production OT / ICS / a running production line**.
- No testing that risks safety, availability of life-safety systems, or physical process integrity.
- No password *cracking* of live accounts beyond authorized offline validation of captured hashes.
- No social engineering of staff unless explicitly scoped in §4.
- No data exfiltration to personal/uncontrolled storage; evidence handled per §6.

## 3. Scope — IN

| Asset / range / system | Identifier (IP/host/URL/SSID) | Owner confirms authority [initials] |
|------------------------|-------------------------------|-------------------------------------|
| `[e.g. Corporate /24]` | `[10.x.x.0/24]` | |
| `[External IPs]` | `[a.b.c.d]` | |
| `[Guest WiFi]` | `[SSID]` | |
| `[Web app]` | `[https://…]` | |

**Third-party / cloud caveat:** any asset hosted by a third party (cloud, SaaS, ISP, colo) requires
that provider's own authorization. List provider consents obtained: `[…]`.

## 4. Scope — OUT (explicitly excluded)

- Production OT/ICS/PLC/SCADA/HMI networks: `[ranges]`
- Life-safety / physical-security systems: `[…]`
- Any asset not listed in §3.
- Personal devices, BYOD, employee personal accounts.
- `[other exclusions]`

## 5. Testing window & rules

| Item | Value |
|------|-------|
| Start (UTC / local) | `[…]` |
| End (UTC / local) | `[…]` |
| Permitted hours | `[e.g. business hours only / after-hours]` |
| Source IP(s) / assessor kit MAC | `[so blue team can distinguish you]` |
| Emergency stop contact | `[name, phone, 24/7]` |
| Notify-on-critical protocol | `[who to call immediately if a critical/imminent risk is found]` |

**Stop conditions:** assessor halts and notifies immediately on discovery of (a) an active breach /
prior compromise, (b) evidence of a crime, (c) instability risk to production, (d) child-safety or
imminent-harm material. Continuation requires client instruction.

## 6. Data handling & confidentiality

- Evidence containing **PHI/PII/trade secrets** is minimized to what proves a finding, **encrypted at
  rest**, and handled per **HIPAA Security Rule** and **LFPDPPP** (MX). Cross-border transfer of any
  such data to the US parent requires the lawful-transfer basis stated here: `[…]`.
- Chain of custody maintained for all evidence (see report template appendix). Every item hashed
  (SHA-256) at collection.
- Retention: evidence retained `[N]` days then securely destroyed, unless litigation-hold applies.
- NDA reference: `[…]`.

## 7. Liability, indemnity, limitations

- Assessment is a **point-in-time, best-effort** review; absence of a finding is **not** a warranty of
  security. (Stated in report as a limitation.)
- Liability cap, indemnification, and hold-harmless per MSA §`[…]`.
- Assessor warrants competence and E&O coverage per §1; client warrants authority to authorize per §3.

## 8. Deliverable & escalation

- Deliverable: framework-mapped findings report (`03-findings-report-TEMPLATE.md`), fixed scope/price.
- **Fixed fee:** `[$ amount]` — payable regardless of findings (removes any incentive to inflate).
- Escalation decision (deeper assessment, remediation, IR) is the **client's**; assessor may recommend
  but does not perform the escalation under this authorization.

## 9. Authorization signatures

By signing, the client represents it has authority to authorize testing of the assets in §3 and
authorizes the assessor to perform the scoped activities during the §5 window.

| | Name | Title | Signature | Date |
|-|------|-------|-----------|------|
| Client authorizing signer | | | | |
| US parent (if required) | | | | |
| Assessor | | | | |

---

### Pre-flight checklist (assessor, before touching anything)
- [ ] MSA signed and current
- [ ] SOW signed
- [ ] This RoE signed by an authorized client signer
- [ ] Third-party/cloud consents obtained for any hosted asset in scope
- [ ] Emergency stop + notify-on-critical contacts confirmed reachable
- [ ] Assessor source IP/MAC shared with client
- [ ] E&O policy active
- [ ] Evidence encryption + custody log ready

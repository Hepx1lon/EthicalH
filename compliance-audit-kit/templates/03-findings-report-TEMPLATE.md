---
title: Security Compliance Assessment — Findings Report — TEMPLATE
type: template
version: 1.0
classification: CONFIDENTIAL — Attorney-Client / Work Product (if applicable)
tags: [template, report, findings, deliverable, court-grade]
---

# Security Compliance Assessment — Findings Report

**CONFIDENTIAL**  ·  Prepared for `[Client legal name]` and `[US parent / counsel / insurer]`
`[If engaged through counsel: mark "Attorney-Client Privileged / Prepared at direction of counsel / Work Product" — confirm with the engaging attorney.]`

| | |
|-|-|
| Client | `[legal entity, location]` |
| Engagement / SOW # | `[…]` · Authorization (RoE) ref: `[…]` |
| Assessment window | `[start – end, UTC/local]` |
| Assessor | `[name, entity, credentials — e.g. CISA, forensic examiner]` |
| Report date / version | `[date] / v[…]` |
| Distribution | `[named recipients only]` |

---

## 0. Legal notice & limitations

- This report reflects a **point-in-time, best-effort** assessment of the scoped assets only
  (§2). **Absence of a finding is not a warranty** that no vulnerability exists.
- Testing was performed **under written authorization** (RoE ref above) and limited to the agreed
  scope and intensity. Excluded systems (notably production OT) were **not** actively tested.
- Findings are stated objectively against the named frameworks. **Escalation and remediation
  decisions rest with the client** and its advisors; the assessor performed no remediation.
- Evidence was collected under chain of custody (Appendix A) and is available for verification.
- Prepared to be **auditable and defensible**; where used in legal/insurance proceedings, refer to
  the methodology (§4) and evidence log (Appendix A).

---

## 1. Executive summary (non-technical — for parent / insurer / counsel)

`[3–6 sentences: what was assessed, the overall posture, the 2–3 most material risks in business
terms, and whether a deeper assessment is warranted. No jargon. This is the page the decision-maker
reads.]`

**Overall posture:** `[e.g. Below the baseline expected for CIS IG1 / cyber-insurance eligibility]`

| Severity | Count | Cyber-insurance-relevant |
|----------|-------|--------------------------|
| Critical | `[n]` | `[n]` |
| High | `[n]` | `[n]` |
| Medium | `[n]` | |
| Low / Info | `[n]` | |

**Bottom line:** `[e.g. Three Critical gaps directly conflict with standard US cyber-insurance
requirements (MFA on remote access, EDR coverage, tested offline backups). A follow-on assessment
is recommended — see §7.]`

---

## 2. Scope & authorization

- Assets in scope (per RoE §3): `[…]`
- Explicitly out of scope (per RoE §4): `[…, incl. production OT]`
- Authorizing signer: `[name, title, date]`
- Engagement type/intensity: `[passive / active non-intrusive / active intrusive]`

## 3. Framework coverage

**CIS Controls v8 — IG1 scorecard**

| CIS Control (IG1) | Status | Notes |
|-------------------|--------|-------|
| 1 Inventory HW | `[✅/⚠️/❌]` | |
| 2 Inventory SW | | |
| 3 Data Protection | | |
| 4 Secure Config | | |
| 5 Account Mgmt | | |
| 6 Access Control (MFA) | | |
| 7 Vuln Mgmt | | |
| 8 Audit Logs | | |
| 10 Malware Defense | | |
| 11 Data Recovery | | |
| 12 Network Infra | | |
| 14 Sec Awareness | | |
| 17 Incident Response | | |

**NIST CSF 2.0 function summary:** GV `[…]` · ID `[…]` · PR `[…]` · DE `[…]` · RS `[…]` · RC `[…]`

**Regulatory overlays:** HIPAA `[n/a or mapped]` · NIST 800-171/CMMC `[n/a or gap#]`

## 4. Methodology

`[State the approach so any competent professional could reproduce it and reach the same findings:
frameworks used (CIS v8 IG1, NIST CSF 2.0, cyber-insurance control set), phases (remote recon →
authorized on-site assessment), the assessment-first / non-intrusive posture, tools and versions
(Appendix B), and the risk-rating method below. This section is what makes the report defensible.]`

**Risk rating method:** each finding rated on **Likelihood × Impact** (qualitative matrix below);
technical severity cross-referenced to **CVSS 3.1** where a CVE applies. Business/insurance impact
stated separately.

| | Impact: Low | Impact: Med | Impact: High |
|-|-------------|-------------|--------------|
| **Likelihood High** | Medium | High | Critical |
| **Likelihood Med** | Low | Medium | High |
| **Likelihood Low** | Info | Low | Medium |

---

## 5. Findings

> One block per finding. Each is self-contained and evidence-backed. Order by severity.

### Finding [F-01] — `[Short title]`

| Field | Value |
|-------|-------|
| Severity | `[Critical/High/Med/Low]` (Likelihood `[…]` × Impact `[…]`) |
| Affected assets | `[IP/host/system]` |
| Framework mapping | `[CIS 6.3; NIST CSF PR.AA-03; cyber-insurance: MFA requirement]` |
| CVSS (if CVE) | `[score / vector / CVE-…]` |

**Description.** `[What the gap is, factually.]`

**Evidence.** `[What proves it — screenshot/scan/config. Reference the custody item + hash.]`
Evidence items: `[EV-003 (screenshot, sha256 …), EV-004 (nmap output, sha256 …)]` — see Appendix A.

**Business / insurance impact.** `[Plain-language consequence: e.g. "Directly conflicts with the
MFA condition in standard US cyber-insurance policies; a claim could be contested. Enables remote
account takeover from the internet."]`

**Recommendation.** `[Specific, actionable remediation. Prioritized.]`

**References.** `[CIS control text, vendor advisory, CVE, HIPAA citation]`

---

#### Worked example (delete before delivery)

### Finding [F-01] — Internet-exposed RDP without MFA

| Field | Value |
|-------|-------|
| Severity | **Critical** (Likelihood High × Impact High) |
| Affected assets | 201.x.x.x:3389 (host SRV-APP01) |
| Framework mapping | CIS v8 6.3 & 12.7; NIST CSF PR.AA-03; **cyber-insurance: MFA on remote access** |
| CVSS | N/A (config exposure) |

**Description.** RDP (TCP/3389) on SRV-APP01 is reachable from the public internet with password-only
authentication; no MFA and no VPN gateway in front of it.

**Evidence.** Shodan record + confirming authorized nmap from assessor source IP; login prompt reached
(no credentials submitted). Items EV-003 (nmap, sha256 a1b2…), EV-004 (screenshot, sha256 c3d4…) — Appendix A.

**Business / insurance impact.** Exposed RDP is the #1 ransomware entry vector and **violates the MFA
condition present in essentially all current US cyber-insurance policies** — a ransomware claim could
be denied. Remote takeover is achievable by any internet attacker via credential guessing/stuffing.

**Recommendation.** Immediately remove RDP from the public internet; place behind a VPN with MFA, or
adopt an MFA-gated remote-access broker. Enforce account lockout. Priority: **now**.

**References.** CIS v8 §6.3; CISA advisory on RDP exposure.

---

## 6. Cyber-insurance readiness summary (the wedge)

| Common policy requirement | Present? | Finding ref |
|---------------------------|----------|-------------|
| MFA on all remote/privileged access | `[✅/❌]` | `[F-…]` |
| EDR on endpoints & servers | `[…]` | |
| Tested, offline/immutable backups | `[…]` | |
| Email filtering / anti-phishing | `[…]` | |
| Incident response plan | `[…]` | |
| Privileged access management | `[…]` | |
| Security awareness training | `[…]` | |
| Patch / vulnerability management | `[…]` | |

`[Gaps here are the concrete, dollar-anchored justification for the client to act — their own
insurer requires these. This is objective, not a sales pitch.]`

## 7. Escalation recommendation (client-owned decision)

`[Neutral: "Based on the above, a follow-on <deeper assessment / internal audit / IR readiness
review> is warranted, focused on <X>. This decision and its execution rest with the client and its
insurer/counsel; the assessor can advise on scope but does not perform the escalation under the
current authorization."]`

---

## Appendix A — Chain of custody / evidence log

| EV # | Description | Asset/source | Collected (UTC/local) | Method / tool | SHA-256 | By |
|------|-------------|--------------|-----------------------|---------------|---------|----|
| EV-001 | | | | | | |
| EV-002 | | | | | | |

*All evidence stored encrypted; hashes re-verified at delivery on `[date]`. Retention per RoE §6.*

## Appendix B — Tools & versions
`[nmap x.x, Nessus x, PingCastle x, Shodan (date), Kismet x, … — with command lines where relevant.]`

## Appendix C — Glossary
`[Plain-language terms for non-technical readers: MFA, RDP, EDR, OT, segmentation, …]`

---

### Attestation
I attest that this assessment was performed under the authorization referenced herein, that the
findings and evidence are accurately represented, and that the methodology is as described.

`[Assessor name, credentials, signature, date]`

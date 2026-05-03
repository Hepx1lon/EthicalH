# 14 - Reporting & Documentation

Often neglected, always critical. Report writing differentiates professionals from hobbyists.

## Subcategories

```
14-reporting/
├── templates/           # Report templates (exec summary + technical)
├── finding-writeups/    # Reusable finding descriptions
├── engagement-notes/    # Per-engagement documentation
└── tools/               # Reporting tool configs
```

## Key Tools

| Tool | Purpose | Time to Learn |
|------|---------|--------------|
| **CherryTree** | Engagement note-taking (Kali built-in) | 1 hour |
| **Obsidian** | Knowledge management + notes | 2 hours |
| **Ghostwriter** | Self-hosted pentest report management | 3 hours |
| **Flameshot** | Screenshot with annotations | 30 min |
| **Dradis** | Reporting + collaboration platform | 2 hours |

## Report Structure (Standard)

```
1. Executive Summary (non-technical audience)
   - Scope and objectives
   - Key findings summary (Critical/High/Medium/Low counts)
   - Overall risk assessment
   - Top recommendations

2. Methodology
   - Tools and techniques used
   - Testing timeline
   - Scope limitations

3. Findings (per finding)
   - Title
   - Severity (CVSS score)
   - Description
   - Impact
   - Steps to Reproduce (with screenshots)
   - Remediation
   - References

4. Appendices
   - Full tool output
   - Detailed evidence
```

## Key Principles

- Write for TWO audiences: executives (summary) and engineers (findings)
- Every finding needs a clear reproduction path with screenshots
- Remediation advice must be specific and actionable
- Document as you go — don't reconstruct from memory after the engagement
- PNPT certification specifically tests report writing + debrief

## Practice

- Write a report for every HTB machine you root
- Study sample pentest reports (TCM Security publishes examples)
- PNPT exam: requires a professional report + live debrief
- Practice explaining findings to non-technical people

## Time Investment

Ongoing practice. Start writing reports from your first lab machine. Dedicate ~1 week specifically to studying report structure and templates.

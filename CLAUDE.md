# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repository is

Not a software project. It is an **Obsidian vault** (`.obsidian/` at the root) holding a personal
offensive-security study environment plus a client-facing consulting kit. Content is markdown; the
only executable code is `labs/setup.sh` and one small Python script (see Commands).

Two tracks share the vault and are deliberately connected — the workplan treats teaching as the
consulting funnel, so a change to one usually implies the other:

- **Learning track** — `LEARNING_PATH.md` is the spine (Phase 0 through Phase 6, ~52 weeks to OSCP+,
  ROI-ordered — Phase 6 is open-ended specialization). Dirs
  `00-foundations/` … `14-reporting/` are its per-domain landing pads. Most currently hold only a
  README; study notes and machine writeups are the missing content, not missing scaffolding.
- **Business track** — `compliance-audit-kit/` (the delivery product) and
  `business/content-monetization-workplan.md` (the value ladder and phased go-to-market).

Substantive research lives in `resources/knowledge-base/`, indexed by `Knowledge-Base-MOC.md`.

## Commands

There is no build, no test suite, and no linter. Do not go looking for one.

```bash
./labs/setup.sh                          # idempotent toolkit bootstrap; safe to re-run
SKIP_MSF=1 SKIP_DOCKER=1 ./labs/setup.sh # skip sections
```

Skip flags: `SKIP_APT`, `SKIP_PIPX`, `SKIP_GO`, `SKIP_MSF`, `SKIP_DOCKER`, `SKIP_PEAS`. Every step
checks "already installed?" before acting; `apt` and metasploit steps prompt for sudo. The script
ends with a `summary()` that prints INSTALLED/missing for the whole stack — use that to check state
rather than probing tools individually.

```bash
python3 13-ai-security/mcp-security/bridge.py create <path> <content>
python3 13-ai-security/mcp-security/bridge.py append <path> <content> [heading]
```

Obsidian Local REST API client, stdlib-only, no dependencies. Needs `OBSIDIAN_API_KEY` in the
environment or a `.env` beside it (see `.env.template`). Note it targets a **different vault**
(`/home/sss/Documents/SSS`), not this one.

## Environment constraint

The host is **Ubuntu 24.04, not Kali**. Kali package names and `apt install` instructions from
tutorials will not work. Tools route through pipx (impacket, netexec, bloodhound, certipy,
responder), go (ffuf, nuclei), or manual download (Burp/Caido, metasploit, LinPEAS). `labs/setup.sh`
encodes the working install path for each — extend that script rather than writing ad-hoc installs.

## Vault conventions

These are load-bearing; markdown that ignores them is orphaned inside Obsidian.

- **Wikilinks, not paths.** `[[note-name]]` or `[[note-name|Display Text]]`.
- **Register every new note.** Link it from `index.md` (top-level sections) and, for research,
  from `resources/knowledge-base/Knowledge-Base-MOC.md`. An unlinked file is invisible in the graph.
- **Knowledge-base notes carry YAML frontmatter:** `title`, `subtitle`, `author`, `date` (ISO),
  `version`, `tags`.
- **Close notes with a `Related:` footer** of wikilinks back to siblings and `[[index]]`.
- **Absolute dates only.** "2026-06-09", never "last week".
- `extensions/`, `logs/`, and `Untitled.*` are gitignored — `extensions/SocratiCode/CLAUDE.md` is a
  vendored third-party file, not guidance for this repo.

## Accuracy rule

`resources/knowledge-base/tools/adversary-tooling-attack-mapped.md` exists because it *replaced* an
earlier AI-generated file that fabricated success-rate percentages and made wrong technical claims.
Its header records that explicitly. Treat it as the standard for this vault:

- No invented statistics, percentages, prevalence figures, or success rates.
- Anchor claims to primary sources — MITRE ATT&CK technique IDs, OWASP, CIS/NIST controls, vendor docs.
- For offensive tooling, document the detection artifact alongside the technique; the framing here is
  a defender learning offense, not a how-to.

## Compliance audit kit

`compliance-audit-kit/templates/` is a **pipeline, not four independent documents** — each artifact
feeds the next: RoE defines scope → recon pre-qualifies remotely → on-site checklist gathers
framework-mapped evidence → report packages it. Editing one template in isolation breaks the chain;
check the numbered files `00-` through `03-` together.

Three constraints in the kit README are design decisions, not prose. Preserve them:

- **Evidence discipline** — signed RoE before any probe; chain of custody with UTC timestamps;
  `sha256sum` every capture at collection time; read-only/assessment-first by default; never active
  exploitation against production OT or a running line.
- **Anti-extortion structure** — fixed price/fixed scope so findings can't inflate the fee; neutral
  framework-anchored findings; the *client* owns the escalation decision; first-look assessor stays
  separate from remediation and deep-test vendors.
- The kit is explicitly **not legal advice**, and targets are self-owned or contractually authorized
  only. Keep that framing in anything derived from it.

## Git conventions

Conventional Commits with a scope: `docs(business):`, `feat(kit):`, `docs(kb):`, `chore:`.

Isolated work uses git worktrees under `.claude/worktrees/<topic>` on branches named
`worktree-<topic>`, merged into `main` and then pruned (`git worktree remove` + `git branch -d`).
Leaving them registered after merge is the known failure mode.

## Agent configuration

- `.agents/skills/senior-pentester/` — a Socratic-mentor persona for this vault: never hand over the
  full command, redirect to the user's own `LEARNING_PATH.md` phase, enforce "if it's not documented,
  it didn't happen." Read it before answering study questions, and respect the phase the user is
  actually on instead of jumping ahead.
- `.agents/skills/senior-pentester.skill` is a **zip bundle** of that directory. Edit the unpacked
  files; the archive is a build artifact.
- `.antigravity.md` is legacy Antigravity CLI guidance that mostly restates `README.md`. `GEMINI.md`
  and `.gemini/skills/` were removed in favor of the above.

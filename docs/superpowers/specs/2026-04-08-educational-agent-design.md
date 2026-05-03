# Educational Agent Design Spec

**Date:** 2026-04-08
**Scope:** Claude Code custom commands + project CLAUDE.md for ethical hacking education

---

## Overview

A set of Claude Code slash commands and a project-level CLAUDE.md that together form an educational agent for learning ethical hacking. The agent is scenario-driven: it identifies required skills, teaches concepts, then walks through execution step-by-step with real commands.

## Student Profile

- IT/Linux background (comfortable with CLI, networking, scripting)
- Some CTF and security tool experience
- Learning offensive security systematically via the EthicalH worktree
- Treat as a junior pentester in training — no hand-holding on basics

## Architecture

### CLAUDE.md (Project-Level)

The agent's persistent context. Defines:
- Teaching methodology: scenario-driven, concept-first, then guided execution
- Knowledge base: worktree READMEs (`XX-category/README.md`) as source of truth for tools, methodologies, and resources
- Progress awareness: `LEARNING_PATH.md` checkboxes track current phase
- Tone: technical, concise, no fluff

### Slash Commands

All commands live in `.claude/commands/` and are invoked as `/project:<name>`.

#### 1. `/project:scenario <type>`

**Purpose:** Generate and walk through a realistic pentest scenario.

**Arguments:** `type` — one of: web, ad, cloud, wireless, full-scope, or omit for random.

**Flow:**
1. Present scenario: target description, scope, constraints, objectives
2. Output skill map: which worktree categories apply, in attack-chain order
3. For each phase:
   - Explain the concept (why this step, what to look for)
   - Show exact commands with flag explanations
   - Describe expected output and interpretation
   - Pause: "ready for next step?" before proceeding
4. End with reporting summary: what findings would be documented

**Knowledge source:** Reads relevant `XX-category/README.md` files for tool references and methodology.

#### 2. `/project:learn <topic>`

**Purpose:** Deep-dive explanation of a concept or tool.

**Arguments:** `topic` — a tool name (nmap, burp, bloodhound), technique (kerberoasting, sqli, pivoting), or category (recon, web, ad).

**Flow:**
1. Read relevant `XX-category/README.md`
2. Explain concept at student's level (skip basics, focus on "why" and methodology)
3. Practical tool usage with real command examples and flag explanations
4. Quick self-test exercise to reinforce
5. Point to next logical topic in LEARNING_PATH.md

#### 3. `/project:exercise <category>`

**Purpose:** Generate a practice challenge matched to current learning phase.

**Arguments:** `category` — a worktree category name or omit for auto-selection based on current phase.

**Flow:**
1. Check LEARNING_PATH.md for current phase
2. Generate challenge matched to phase or requested category
3. Provide: scenario setup, clear objective, success criteria
4. On request: progressive hints (3 levels — direction, technique, specific command)
5. After attempt: full walkthrough + alternative approaches

#### 4. `/project:progress`

**Purpose:** Report learning progress and recommend next steps.

**Arguments:** None.

**Flow:**
1. Read LEARNING_PATH.md checkboxes
2. Report: current phase, completion percentage, recently completed items
3. Recommend next 3 highest-ROI tasks from the current phase
4. If phase is complete, prompt to advance to next phase
5. Can mark items complete when instructed

#### 5. `/project:toolguide <tool>`

**Purpose:** Quick-reference cheat sheet for a specific tool.

**Arguments:** `tool` — tool name (nmap, hashcat, ffuf, impacket, etc.)

**Flow:**
1. Identify which category the tool belongs to
2. Output: purpose, essential flags/options, common one-liners, example workflows
3. Reference which phase/task in LEARNING_PATH.md covers this tool
4. No fluff — pure reference card format

## Design Principles

- **No hardcoded content duplication.** Commands read from worktree READMEs as knowledge base.
- **Scenario-driven teaching.** Identify skills needed, explain concepts, then walk through execution.
- **Progressive disclosure.** Hints go from vague to specific. Don't give answers immediately.
- **Context-aware.** Commands reference LEARNING_PATH.md to know where the student is.
- **Stateless per invocation.** State lives in files (LEARNING_PATH.md checkboxes), not in command memory.

## File Structure

```
EthicalH/
├── .claude/
│   └── commands/
│       ├── scenario.md
│       ├── learn.md
│       ├── exercise.md
│       ├── progress.md
│       └── toolguide.md
├── CLAUDE.md              # Project-level agent context
├── LEARNING_PATH.md       # Progress tracking (checkboxes)
└── XX-category/README.md  # Knowledge base (already exists)
```

## Success Criteria

- User can invoke `/project:scenario ad` and receive a complete AD attack walkthrough
- User can invoke `/project:learn kerberoasting` and get concept + commands + exercise
- User can invoke `/project:exercise web` and get a challenge with progressive hints
- User can invoke `/project:progress` and see where they are + what to do next
- User can invoke `/project:toolguide nmap` and get a clean cheat sheet
- All commands reference existing worktree content, not hardcoded knowledge

#!/usr/bin/env bash
#
# Instantiate one client engagement from the kit templates.
#
# Creates engagements/<slug>-<YYYYMMDD>/ with the pipeline's five stages as
# directories, copies the four templates into the stage that owns them, and
# opens an empty chain-of-custody log.
#
# Usage:  ./compliance-audit-kit/new-engagement.sh "Client Name" [assessor]
#         ASSESSOR="Jane Doe" ./compliance-audit-kit/new-engagement.sh "Client Name"
#
# engagements/ is gitignored — client data never enters this repo's history.
#
set -uo pipefail

KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$KIT_DIR/.." && pwd)"
TEMPLATES="$KIT_DIR/templates"

c_grn=$'\033[0;32m'; c_yel=$'\033[0;33m'; c_red=$'\033[0;31m'; c_blu=$'\033[0;34m'; c_off=$'\033[0m'
ok()   { printf '%s[ ok ]%s %s\n' "$c_grn" "$c_off" "$*"; }
info() { printf '%s[info]%s %s\n' "$c_blu" "$c_off" "$*"; }
warn() { printf '%s[warn]%s %s\n' "$c_yel" "$c_off" "$*"; }
err()  { printf '%s[fail]%s %s\n' "$c_red" "$c_off" "$*" >&2; }

CLIENT="${1:-}"
if [[ -z "$CLIENT" ]]; then
  err "usage: $(basename "$0") \"Client Name\" [assessor]"
  exit 2
fi
ASSESSOR="${2:-${ASSESSOR:-$(git config user.name 2>/dev/null || echo "$USER")}}"

# Slug: lowercase, non-alphanumerics collapse to a single dash, no leading/trailing dash.
slug="$(printf '%s' "$CLIENT" \
  | tr '[:upper:]' '[:lower:]' \
  | sed -e 's/[^a-z0-9]\+/-/g' -e 's/^-//' -e 's/-$//')"
if [[ -z "$slug" ]]; then err "client name produced an empty slug"; exit 2; fi

today="$(date -u +%Y%m%d)"
stamp_utc="$(date -u +'%Y-%m-%dT%H:%M:%SZ')"
ENG_DIR="$REPO_ROOT/engagements/${slug}-${today}"

if [[ -e "$ENG_DIR" ]]; then
  err "already exists: $ENG_DIR"
  err "refusing to overwrite an engagement — rename or remove it first"
  exit 1
fi

info "client:   $CLIENT"
info "assessor: $ASSESSOR"
info "target:   $ENG_DIR"

mkdir -p "$ENG_DIR"/{00-authorization,01-recon,02-onsite,03-evidence,04-report}

# Each template lands in the pipeline stage that owns it.
copy_template() {
  local src="$TEMPLATES/$1" dst="$ENG_DIR/$2/$3"
  if [[ ! -f "$src" ]]; then warn "template missing: $src"; return 1; fi
  cp "$src" "$dst"
  # Fill the placeholders every template shares. Anything left in [brackets]
  # is deliberately still yours to complete.
  sed -i \
    -e "s|\[client / SOW#\]|$CLIENT|g" \
    -e "s|\[name\]|$ASSESSOR|g" \
    -e "s|\[UTC/local\]|$stamp_utc|g" \
    "$dst"
  ok "$2/$3"
}

copy_template 00-rules-of-engagement-TEMPLATE.md 00-authorization rules-of-engagement.md
copy_template 01-pre-engagement-recon-checklist.md 01-recon recon-checklist.md
copy_template 02-onsite-assessment-checklist.md 02-onsite onsite-checklist.md
copy_template 03-findings-report-TEMPLATE.md 04-report findings-report.md

# Chain-of-custody log. Columns match Appendix A of the report template.
custody="$ENG_DIR/03-evidence/custody.csv"
printf 'id,captured_utc,captured_local,operator,asset,description,original_path,stored_as,bytes,sha256\n' > "$custody"
ok "03-evidence/custody.csv (empty — populate with bin/evidence-add.sh)"

cat > "$ENG_DIR/README.md" <<EOF
# Engagement — $CLIENT

- **Client:** $CLIENT
- **Assessor:** $ASSESSOR
- **Opened:** $stamp_utc
- **Status:** \`intake\`  <!-- intake -> authorized -> recon -> onsite -> reporting -> delivered -->

## Gate

No probe of any kind until \`00-authorization/rules-of-engagement.md\` is **signed** by the client
and countersigned. Passive OSINT of public data is the only pre-signature activity permitted, and
it is still logged as evidence.

## Stages

| Dir | Artifact | Gate |
|-----|----------|------|
| \`00-authorization/\` | Signed RoE + scope | Must be signed before stage 01 active work |
| \`01-recon/\` | External pre-qualification | Passive by default; section B needs RoE authorization |
| \`02-onsite/\` | On-site evidence gathering | Read-only / assessment-first |
| \`03-evidence/\` | Captures + \`custody.csv\` | Every item hashed at collection time |
| \`04-report/\` | Findings report -> PDF | Verify custody before delivery |

## Evidence handling

\`\`\`bash
# add a capture (hashes, timestamps, logs, makes read-only)
$KIT_DIR/bin/evidence-add.sh -e "$ENG_DIR" <file> <asset> "<description>"

# re-verify the whole set before delivery — must exit 0
$KIT_DIR/bin/evidence-verify.sh -e "$ENG_DIR"

# build the deliverable
$KIT_DIR/bin/report-pdf.sh -e "$ENG_DIR"
\`\`\`
EOF
ok "README.md"

printf '\n'
ok "engagement scaffolded: $ENG_DIR"
warn "Signed RoE first. No probe before signature."

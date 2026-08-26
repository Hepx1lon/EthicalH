#!/usr/bin/env bash
#
# Build the client-facing PDF from an engagement's findings report.
#
# A .md file is not a deliverable an insurer's adjuster or US counsel will accept.
# This produces a paginated PDF with a title page, a classification banner, and
# "page N of M" — and refuses to build until the evidence set verifies, so a report
# can never be delivered ahead of an intact chain of custody.
#
# Usage:  report-pdf.sh [-e <engagement-dir>] [--skip-verify]
#
set -uo pipefail

BIN_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

c_grn=$'\033[0;32m'; c_yel=$'\033[0;33m'; c_red=$'\033[0;31m'; c_blu=$'\033[0;34m'; c_off=$'\033[0m'
ok()   { printf '%s[ ok ]%s %s\n' "$c_grn" "$c_off" "$*"; }
info() { printf '%s[info]%s %s\n' "$c_blu" "$c_off" "$*"; }
warn() { printf '%s[warn]%s %s\n' "$c_yel" "$c_off" "$*"; }
err()  { printf '%s[fail]%s %s\n' "$c_red" "$c_off" "$*" >&2; }

ENG=""; SKIP_VERIFY=0
while [[ $# -gt 0 ]]; do
  case "$1" in
    -e) ENG="${2:-}"; shift 2;;
    --skip-verify) SKIP_VERIFY=1; shift;;
    *) err "unknown argument: $1"; exit 2;;
  esac
done

if [[ -z "$ENG" ]]; then
  d="$PWD"
  while [[ "$d" != "/" ]]; do
    if [[ -f "$d/03-evidence/custody.csv" ]]; then ENG="$d"; break; fi
    d="$(dirname "$d")"
  done
fi
[[ -n "$ENG" ]] || { err "no engagement found — pass -e <engagement-dir>"; exit 2; }
ENG="$(cd "$ENG" && pwd)"

SRC="$ENG/04-report/findings-report.md"
[[ -f "$SRC" ]] || { err "report not found: $SRC"; exit 1; }

if ! command -v pandoc >/dev/null 2>&1; then
  err "pandoc missing. Install it:  sudo apt install -y pandoc texlive-xetex"
  exit 1
fi
ENGINE=""
for e in xelatex pdflatex lualatex; do
  command -v "$e" >/dev/null 2>&1 && { ENGINE="$e"; break; }
done
if [[ -z "$ENGINE" ]]; then
  err "no LaTeX engine found. Install one:  sudo apt install -y texlive-xetex"
  exit 1
fi

# Chain of custody gates the deliverable. This is the whole point of the kit.
if [[ "$SKIP_VERIFY" == "1" ]]; then
  warn "--skip-verify: building a DRAFT with an unverified evidence set. Do not deliver this."
else
  info "verifying evidence set before build"
  if ! "$BIN_DIR/evidence-verify.sh" -e "$ENG"; then
    err "evidence verification failed — refusing to build a deliverable report"
    err "fix the custody log, or pass --skip-verify to build a draft"
    exit 1
  fi
fi

CLIENT="$(grep -m1 '^- \*\*Client:\*\*' "$ENG/README.md" 2>/dev/null | sed 's/^- \*\*Client:\*\* *//')"
CLIENT="${CLIENT:-$(basename "$ENG")}"
ASSESSOR="$(grep -m1 '^- \*\*Assessor:\*\*' "$ENG/README.md" 2>/dev/null | sed 's/^- \*\*Assessor:\*\* *//')"
ASSESSOR="${ASSESSOR:-${ASSESSOR_NAME:-$USER}}"
DATED="$(date -u +'%Y-%m-%d')"
OUT="$ENG/04-report/$(basename "$ENG")-findings-report.pdf"

hdr_tex="$(mktemp)"
trap 'rm -f "$hdr_tex"' EXIT
cat > "$hdr_tex" <<'TEX'
\usepackage{fancyhdr}
\usepackage{lastpage}
\usepackage{xcolor}
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\footrulewidth}{0.4pt}
\fancyhead[L]{\small\nouppercase{\leftmark}}
\fancyhead[R]{\small\textcolor{red}{CONFIDENTIAL}}
\fancyfoot[L]{\small Security Compliance Assessment}
\fancyfoot[C]{\small Page \thepage\ of \pageref{LastPage}}
\fancyfoot[R]{\small\today}
\fancypagestyle{plain}{%
  \fancyhf{}%
  \fancyfoot[C]{\small Page \thepage\ of \pageref{LastPage}}%
  \renewcommand{\headrulewidth}{0pt}%
}
TEX

info "client:   $CLIENT"
info "engine:   $ENGINE"
info "output:   $OUT"

# The default TeX fonts carry no emoji, and a deliverable with missing glyphs
# reads as sloppy to an adjuster. Substitute plain-text markers in a temp copy;
# the source markdown keeps its emoji for on-screen review.
BUILD_SRC="$(mktemp --suffix=.md)"
trap 'rm -f "$hdr_tex" "$BUILD_SRC"' EXIT
sed -e 's/✅/[PASS]/g' \
    -e 's/❌/[FAIL]/g' \
    -e 's/⚠️/[WARN]/g' \
    -e 's/⚠/[WARN]/g' \
    -e 's/→/->/g' \
    "$SRC" > "$BUILD_SRC"

pandoc "$BUILD_SRC" \
  --from=gfm \
  --pdf-engine="$ENGINE" \
  --include-in-header="$hdr_tex" \
  --metadata title="Security Compliance Assessment — Findings Report" \
  --metadata subtitle="$CLIENT" \
  --metadata author="$ASSESSOR" \
  --metadata date="$DATED" \
  --toc --toc-depth=2 \
  --number-sections \
  -V documentclass=report \
  -V geometry:margin=1in \
  -V fontsize=11pt \
  -V colorlinks=true \
  -V linkcolor=black \
  -V urlcolor=blue \
  -o "$OUT" || { err "pandoc build failed"; exit 1; }

ok "built: $OUT"
sha="$(sha256sum "$OUT" | cut -d' ' -f1)"
info "deliverable sha256: $sha"
warn "Record this hash with the delivery. Delete the worked example from the template before sending."

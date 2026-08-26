#!/usr/bin/env bash
#
# Register one artifact into an engagement's evidence set.
#
# Hashes at collection time, stamps UTC + local, records the operator, copies the
# file under a stable evidence ID, makes the stored copy read-only, and appends a
# row to custody.csv. This implements the "hash everything / chain of custody"
# requirement in compliance-audit-kit/README.md — done by hand it does not survive
# a real engagement, and a custody log with gaps is worse than no claim to one.
#
# Usage:
#   evidence-add.sh -e <engagement-dir> <file> <asset> "<description>"
#   evidence-add.sh <file> <asset> "<description>"      # if run from inside one
#
# The original is left untouched; the stored copy is the evidentiary one.
#
set -uo pipefail

c_grn=$'\033[0;32m'; c_yel=$'\033[0;33m'; c_red=$'\033[0;31m'; c_blu=$'\033[0;34m'; c_off=$'\033[0m'
ok()   { printf '%s[ ok ]%s %s\n' "$c_grn" "$c_off" "$*"; }
info() { printf '%s[info]%s %s\n' "$c_blu" "$c_off" "$*"; }
warn() { printf '%s[warn]%s %s\n' "$c_yel" "$c_off" "$*"; }
err()  { printf '%s[fail]%s %s\n' "$c_red" "$c_off" "$*" >&2; }

ENG=""
if [[ "${1:-}" == "-e" ]]; then
  ENG="${2:-}"; shift 2
fi

SRC="${1:-}"; ASSET="${2:-}"; DESC="${3:-}"
if [[ -z "$SRC" || -z "$ASSET" || -z "$DESC" ]]; then
  err "usage: $(basename "$0") [-e <engagement-dir>] <file> <asset> \"<description>\""
  err "  <asset> identifies where it came from: hostname, IP, or physical location"
  exit 2
fi

# Locate the engagement: explicit -e, else walk up looking for the custody log.
if [[ -z "$ENG" ]]; then
  d="$PWD"
  while [[ "$d" != "/" ]]; do
    if [[ -f "$d/03-evidence/custody.csv" ]]; then ENG="$d"; break; fi
    d="$(dirname "$d")"
  done
fi
if [[ -z "$ENG" ]]; then
  err "no engagement found — pass -e <engagement-dir>, or run from inside one"
  exit 2
fi
ENG="$(cd "$ENG" && pwd)"

CUSTODY="$ENG/03-evidence/custody.csv"
STORE="$ENG/03-evidence"
[[ -f "$CUSTODY" ]] || { err "custody log missing: $CUSTODY"; exit 1; }
[[ -f "$SRC" ]]     || { err "not a file: $SRC"; exit 1; }

command -v python3 >/dev/null 2>&1 || { err "python3 required (CSV quoting must be handled correctly)"; exit 1; }

# Next evidence ID: one past the highest already recorded, so re-runs never collide.
# Parsed with the csv module — fields are quoted, and descriptions contain commas.
last="$(python3 - "$CUSTODY" <<'PY'
import csv, re, sys
hi = 0
with open(sys.argv[1], newline='') as fh:
    for row in csv.reader(fh):
        if not row or row[0] == 'id':
            continue
        m = re.search(r'(\d+)$', row[0])
        if m:
            hi = max(hi, int(m.group(1)))
print(hi)
PY
)"
next=$(( ${last:-0} + 1 ))
EID="$(printf 'E-%03d' "$next")"

# Hash the ORIGINAL at collection time — before the copy, so the recorded hash
# describes what was actually captured.
sha="$(sha256sum "$SRC" | cut -d' ' -f1)"
bytes="$(stat -c%s "$SRC")"
utc="$(date -u +'%Y-%m-%dT%H:%M:%SZ')"
local_ts="$(date +'%Y-%m-%dT%H:%M:%S%z')"
operator="${ASSESSOR:-$(git config user.name 2>/dev/null || echo "$USER")}"

base="$(basename "$SRC")"
stored="${EID}_${base}"
dst="$STORE/$stored"
if [[ -e "$dst" ]]; then err "stored name already taken: $dst"; exit 1; fi

cp -p "$SRC" "$dst" || { err "copy failed"; exit 1; }

# Verify the copy landed intact before we commit a row claiming it did.
copy_sha="$(sha256sum "$dst" | cut -d' ' -f1)"
if [[ "$copy_sha" != "$sha" ]]; then
  err "copy hash mismatch — storage may be faulty. Removing copy, nothing logged."
  rm -f "$dst"
  exit 1
fi

chmod 444 "$dst"

# CSV-quote: double any embedded quotes, wrap every field.
q() { printf '"%s"' "${1//\"/\"\"}"; }
{
  printf '%s,%s,%s,%s,%s,%s,%s,%s,%s,%s\n' \
    "$(q "$EID")" "$(q "$utc")" "$(q "$local_ts")" "$(q "$operator")" \
    "$(q "$ASSET")" "$(q "$DESC")" "$(q "$(readlink -f "$SRC")")" \
    "$(q "$stored")" "$(q "$bytes")" "$(q "$sha")"
} >> "$CUSTODY"

ok "$EID  $stored"
info "sha256:   $sha"
info "captured: $utc  ($local_ts)"
info "operator: $operator   asset: $ASSET"
warn "Stored copy is read-only (444). Verify the set before delivery: evidence-verify.sh"

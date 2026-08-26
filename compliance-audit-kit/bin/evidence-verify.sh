#!/usr/bin/env bash
#
# Re-verify an engagement's whole evidence set against custody.csv.
#
# Run this before delivery. Every stored artifact is re-hashed and compared to the
# hash recorded at collection time. Exits non-zero if ANY item fails, so it can gate
# a delivery step. Also flags files sitting in 03-evidence/ that were never logged —
# an unlogged artifact breaks the chain just as badly as a mismatched one.
#
# Usage:  evidence-verify.sh [-e <engagement-dir>]
#
set -uo pipefail

c_grn=$'\033[0;32m'; c_yel=$'\033[0;33m'; c_red=$'\033[0;31m'; c_blu=$'\033[0;34m'; c_off=$'\033[0m'
ok()   { printf '  %s%-10s%s %s\n' "$c_grn" "OK" "$c_off" "$*"; }
bad()  { printf '  %s%-10s%s %s\n' "$c_red" "MISMATCH" "$c_off" "$*"; }
gone() { printf '  %s%-10s%s %s\n' "$c_red" "MISSING" "$c_off" "$*"; }
stray(){ printf '  %s%-10s%s %s\n' "$c_yel" "UNLOGGED" "$c_off" "$*"; }
info() { printf '%s[info]%s %s\n' "$c_blu" "$c_off" "$*"; }
err()  { printf '%s[fail]%s %s\n' "$c_red" "$c_off" "$*" >&2; }

ENG=""
[[ "${1:-}" == "-e" ]] && { ENG="${2:-}"; shift 2; }

if [[ -z "$ENG" ]]; then
  d="$PWD"
  while [[ "$d" != "/" ]]; do
    if [[ -f "$d/03-evidence/custody.csv" ]]; then ENG="$d"; break; fi
    d="$(dirname "$d")"
  done
fi
[[ -n "$ENG" ]] || { err "no engagement found — pass -e <engagement-dir>"; exit 2; }
ENG="$(cd "$ENG" && pwd)"

CUSTODY="$ENG/03-evidence/custody.csv"
STORE="$ENG/03-evidence"
[[ -f "$CUSTODY" ]] || { err "custody log missing: $CUSTODY"; exit 1; }

info "engagement: $ENG"
info "verifying against: $CUSTODY"
printf '\n'

pass=0; fail=0; missing=0
declare -A logged=()

command -v python3 >/dev/null 2>&1 || { err "python3 required (CSV quoting must be handled correctly)"; exit 1; }

# Descriptions legitimately contain commas, so the log must be parsed as real CSV,
# not split on ','. python3 emits id/stored/sha separated by \x1f, which cannot
# occur in the field text.
while IFS=$'\x1f' read -r eid stored sha; do
  [[ -z "${eid:-}" ]] && continue

  logged["$stored"]=1
  path="$STORE/$stored"
  if [[ ! -f "$path" ]]; then
    gone "$eid  $stored"
    missing=$(( missing + 1 ))
    continue
  fi
  now="$(sha256sum "$path" | cut -d' ' -f1)"
  if [[ "$now" == "$sha" ]]; then
    ok "$eid  $stored"
    pass=$(( pass + 1 ))
  else
    bad "$eid  $stored"
    printf '             recorded: %s\n' "$sha"
    printf '             current:  %s\n' "$now"
    fail=$(( fail + 1 ))
  fi
done < <(python3 - "$CUSTODY" <<'PY'
import csv, sys
with open(sys.argv[1], newline='') as fh:
    for row in csv.reader(fh):
        if not row or row[0] == 'id' or len(row) < 10:
            continue
        # id, stored_as, sha256
        print('\x1f'.join((row[0], row[7], row[9])))
PY
)

# Anything in the store that no row claims.
strays=0
while IFS= read -r p; do
  b="$(basename "$p")"
  [[ "$b" == "custody.csv" ]] && continue
  if [[ -z "${logged[$b]:-}" ]]; then
    stray "$b"
    strays=$(( strays + 1 ))
  fi
done < <(find "$STORE" -maxdepth 1 -type f | sort)

printf '\n'
info "verified $pass · mismatched $fail · missing $missing · unlogged $strays"

if (( fail > 0 || missing > 0 || strays > 0 )); then
  err "evidence set is NOT deliverable — resolve every line above first"
  exit 1
fi
printf '%s[ ok ]%s evidence set intact — safe to deliver\n' "$c_grn" "$c_off"

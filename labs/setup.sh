#!/usr/bin/env bash
#
# EthicalH toolkit bootstrap — idempotent installer for the core pentest stack.
#
# Target: Ubuntu 24.04 (NOT Kali — repos differ; this script bridges the gap).
# Order follows the ROI-ranked priority table in ../LEARNING_PATH.md.
#
# Safe to re-run: every step checks "already installed?" before acting.
# Some steps need sudo (apt, metasploit). Run interactively:  ./labs/setup.sh
# Skip a section with env flags, e.g.:  SKIP_MSF=1 SKIP_DOCKER=1 ./labs/setup.sh
#
set -uo pipefail

# ---- config -----------------------------------------------------------------
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORDLISTS_DIR="$REPO_ROOT/resources/wordlists"
POST_EX_DIR="$REPO_ROOT/06-post-exploitation"
TOOLS_DIR="$REPO_ROOT/resources/tools"

SKIP_APT="${SKIP_APT:-0}"
SKIP_PIPX="${SKIP_PIPX:-0}"
SKIP_GO="${SKIP_GO:-0}"
SKIP_MSF="${SKIP_MSF:-0}"
SKIP_DOCKER="${SKIP_DOCKER:-0}"
SKIP_PEAS="${SKIP_PEAS:-0}"
SKIP_AUDIT="${SKIP_AUDIT:-0}"

# ---- pretty -----------------------------------------------------------------
c_grn=$'\033[0;32m'; c_yel=$'\033[0;33m'; c_red=$'\033[0;31m'; c_blu=$'\033[0;34m'; c_off=$'\033[0m'
ok()    { printf '%s[ ok ]%s %s\n'   "$c_grn" "$c_off" "$*"; }
skip()  { printf '%s[skip]%s %s\n'   "$c_yel" "$c_off" "$*"; }
info()  { printf '%s[info]%s %s\n'   "$c_blu" "$c_off" "$*"; }
warn()  { printf '%s[warn]%s %s\n'   "$c_yel" "$c_off" "$*"; }
err()   { printf '%s[fail]%s %s\n'   "$c_red" "$c_off" "$*" >&2; }
hdr()   { printf '\n%s=== %s ===%s\n' "$c_blu" "$*" "$c_off"; }

have()  { command -v "$1" >/dev/null 2>&1; }

# ---- guards -----------------------------------------------------------------
if [[ -f /etc/os-release ]]; then . /etc/os-release; fi
if [[ "${ID:-}" != "ubuntu" && "${ID_LIKE:-}" != *debian* ]]; then
  warn "Not Ubuntu/Debian (${PRETTY_NAME:-unknown}). apt steps may fail; pipx/go steps still fine."
fi

# ---- 1. apt base (needs sudo) ----------------------------------------------
# Hashcat #8, John, gobuster, nikto, seclists, plus pipx + plumbing.
apt_base() {
  hdr "1. apt base packages  (Hashcat #8, John, gobuster, nikto, seclists, pipx)"
  [[ "$SKIP_APT" == "1" ]] && { skip "SKIP_APT=1"; return; }
  local pkgs=(pipx hashcat john gobuster nikto seclists curl git python3-venv)
  local missing=()
  for p in "${pkgs[@]}"; do
    dpkg -s "$p" >/dev/null 2>&1 && ok "$p present" || missing+=("$p")
  done
  if [[ ${#missing[@]} -eq 0 ]]; then ok "all apt base packages present"; return; fi
  info "installing: ${missing[*]}"
  sudo apt update && sudo apt install -y "${missing[@]}" || { err "apt install failed"; return 1; }
  have pipx && pipx ensurepath >/dev/null 2>&1 || true
}

# ---- 2. pipx tools (no sudo) ------------------------------------------------
# Impacket #4, NetExec #6, BloodHound #3 collector, Certipy #10, Responder #11.
pipx_tools() {
  hdr "2. pipx tools  (Impacket #4, NetExec #6, BloodHound #3, Certipy #10, Responder #11)"
  [[ "$SKIP_PIPX" == "1" ]] && { skip "SKIP_PIPX=1"; return; }
  if ! have pipx; then err "pipx missing — run section 1 first (or apt install pipx)"; return 1; fi
  pipx ensurepath >/dev/null 2>&1 || true
  # pkg-spec : binary-it-provides
  local specs=(
    "impacket:impacket-secretsdump"
    "netexec:nxc"
    "bloodhound:bloodhound-python"
    "certipy-ad:certipy"
    "responder:responder"
  )
  for s in "${specs[@]}"; do
    local pkg="${s%%:*}" bin="${s##*:}"
    if have "$bin"; then ok "$pkg present ($bin)"; else
      info "pipx install $pkg"
      pipx install "$pkg" || warn "pipx install $pkg failed (continuing)"
    fi
  done
}

# ---- 3. go tools (no sudo) --------------------------------------------------
# ffuf #7, nuclei #14.
go_tools() {
  hdr "3. go tools  (ffuf #7, nuclei #14)"
  [[ "$SKIP_GO" == "1" ]] && { skip "SKIP_GO=1"; return; }
  if ! have go; then warn "go missing — skipping (apt install golang-go to enable)"; return; fi
  local gobin; gobin="$(go env GOPATH)/bin"
  case ":$PATH:" in *":$gobin:"*) :;; *) warn "$gobin not on PATH — add it to ~/.zshrc";; esac
  if have ffuf; then ok "ffuf present"; else
    info "go install ffuf"; go install github.com/ffuf/ffuf/v2@latest || warn "ffuf install failed"
  fi
  if have nuclei; then ok "nuclei present"; else
    info "go install nuclei"; go install github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest || warn "nuclei install failed"
  fi
}

# ---- 4. Metasploit #5 (needs sudo) -----------------------------------------
metasploit() {
  hdr "4. Metasploit #5"
  [[ "$SKIP_MSF" == "1" ]] && { skip "SKIP_MSF=1"; return; }
  if have msfconsole; then ok "metasploit present"; return; fi
  info "fetching rapid7 omnibus installer"
  local inst=/tmp/msfinstall
  curl -fsSL https://raw.githubusercontent.com/rapid7/metasploit-omnibus/master/config/templates/metasploit-framework-wrappers/msfupdate.erb -o "$inst" \
    && chmod 755 "$inst" && sudo "$inst" || warn "metasploit install failed"
}

# ---- 5. BloodHound CE GUI #3 (docker) --------------------------------------
bloodhound_gui() {
  hdr "5. BloodHound CE GUI #3  (docker compose)"
  [[ "$SKIP_DOCKER" == "1" ]] && { skip "SKIP_DOCKER=1"; return; }
  if ! have docker; then warn "docker missing — skipping GUI (collector still installed via pipx)"; return; fi
  local compose="$REPO_ROOT/labs/bloodhound-compose.yml"
  if [[ -f "$compose" ]]; then ok "compose file already present: $compose"; else
    info "fetching BloodHound CE compose file"
    curl -fsSL https://ghst.ly/getbhce -o "$compose" || { warn "fetch failed"; return; }
  fi
  info "GUI not auto-started. Launch when needed:"
  printf '       docker compose -f %s up -d\n' "$compose"
  warn "First run prints a one-time admin password in the container logs."
}

# ---- 6. LinPEAS / WinPEAS #9 (download scripts) ----------------------------
peas() {
  hdr "6. LinPEAS / WinPEAS #9  (post-ex enum scripts)"
  [[ "$SKIP_PEAS" == "1" ]] && { skip "SKIP_PEAS=1"; return; }
  local dst="$POST_EX_DIR/linux-privesc"; mkdir -p "$dst"
  local base="https://github.com/peass-ng/PEASS-ng/releases/latest/download"
  declare -A files=(
    ["$dst/linpeas.sh"]="$base/linpeas.sh"
    ["$POST_EX_DIR/windows-privesc/winPEASx64.exe"]="$base/winPEASx64.exe"
  )
  for out in "${!files[@]}"; do
    mkdir -p "$(dirname "$out")"
    if [[ -s "$out" ]]; then ok "$(basename "$out") present"; else
      info "download $(basename "$out")"
      curl -fsSL "${files[$out]}" -o "$out" && chmod +x "$out" 2>/dev/null || warn "download $(basename "$out") failed"
    fi
  done
}

# ---- 7. wordlist symlinks ---------------------------------------------------
wordlists() {
  hdr "7. wordlist symlinks"
  mkdir -p "$WORDLISTS_DIR"
  if [[ -d /usr/share/seclists ]]; then
    [[ -e "$WORDLISTS_DIR/seclists" ]] && ok "seclists symlink present" \
      || { ln -s /usr/share/seclists "$WORDLISTS_DIR/seclists" && ok "linked seclists"; }
  else warn "seclists not found (run section 1)"; fi
  if [[ -f /usr/share/wordlists/rockyou.txt.gz && ! -f /usr/share/wordlists/rockyou.txt ]]; then
    info "gunzip rockyou.txt"; sudo gunzip -k /usr/share/wordlists/rockyou.txt.gz 2>/dev/null || true
  fi
  [[ -f /usr/share/wordlists/rockyou.txt ]] && {
    [[ -e "$WORDLISTS_DIR/rockyou.txt" ]] || ln -s /usr/share/wordlists/rockyou.txt "$WORDLISTS_DIR/rockyou.txt"
    ok "rockyou linked"
  }
}

# ---- 8. compliance-audit toolchain (no sudo) --------------------------------
# The sellable product needs a SMALLER, read-only stack than the learning path:
# assessment-first means no exploitation tooling. These are the tools named in
# compliance-audit-kit/templates/01-pre-engagement-recon-checklist.md (A2, B4, B5).
audit_tools() {
  hdr "8. compliance-audit toolchain  (subfinder, httpx, amass, testssl)"
  [[ "$SKIP_AUDIT" == "1" ]] && { skip "SKIP_AUDIT=1"; return; }

  if have go; then
    local gobin; gobin="$(go env GOPATH)/bin"
    case ":$PATH:" in *":$gobin:"*) :;; *) warn "$gobin not on PATH — add it to ~/.zshrc";; esac
    # binary : go-install-path
    local specs=(
      "subfinder:github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest"
      "httpx:github.com/projectdiscovery/httpx/cmd/httpx@latest"
      "amass:github.com/owasp-amass/amass/v4/...@master"
    )
    for s in "${specs[@]}"; do
      local bin="${s%%:*}" path="${s#*:}"
      if have "$bin"; then ok "$bin present"; else
        info "go install $bin"
        go install "$path" || warn "$bin install failed (continuing)"
      fi
    done
  else
    warn "go missing — skipping subfinder/httpx/amass (apt install golang-go to enable)"
  fi

  # testssl.sh ships as a git checkout, not a package.
  local tdir="$TOOLS_DIR/testssl.sh"
  if [[ -x "$tdir/testssl.sh" ]]; then
    ok "testssl.sh present"
  else
    info "cloning testssl.sh"
    mkdir -p "$TOOLS_DIR"
    git clone --depth 1 https://github.com/testssl/testssl.sh "$tdir" >/dev/null 2>&1 \
      && ok "cloned testssl.sh -> $tdir" || warn "testssl.sh clone failed"
  fi
  [[ -x "$tdir/testssl.sh" ]] && info "run it as: $tdir/testssl.sh <host>"

  # PDF deliverables need pandoc + a TeX engine; both are apt-only (sudo), so they
  # are reported here rather than installed in this no-sudo section.
  have pandoc || warn "pandoc missing — needed for report PDFs: sudo apt install -y pandoc texlive-xetex"

  warn "Recon checklist section B is ACTIVE scanning — only with a signed RoE authorizing it."
}

# ---- manual reminders -------------------------------------------------------
manual_notes() {
  hdr "MANUAL — not apt-installable"
  cat <<'EOF'
  Burp #2 / Caido (web proxy — pick ONE as daily driver; they are alternatives):
    - Caido (free, recommended): https://caido.io/download  -> sudo dpkg -i caido*.deb
    - Burp Community (free):     https://portswigger.net/burp/communitydownload  (interactive .sh)
  Wireless (Phase 4 — needs monitor-mode USB adapter + VM USB passthrough):
    sudo apt install -y wifite aircrack-ng reaver
EOF
}

# ---- summary ----------------------------------------------------------------
summary() {
  hdr "SUMMARY — toolkit status"
  local tools=(nmap ffuf gobuster nikto nuclei hashcat john msfconsole \
               nxc impacket-secretsdump bloodhound-python certipy responder \
               sqlmap smbclient docker)
  for t in "${tools[@]}"; do
    if have "$t"; then printf '  %s%-22s INSTALLED%s\n' "$c_grn" "$t" "$c_off"
    else               printf '  %s%-22s missing%s\n'   "$c_red" "$t" "$c_off"; fi
  done

  hdr "SUMMARY — compliance-audit toolchain (the sellable stack)"
  local audit=(nmap subfinder httpx amass pandoc)
  for t in "${audit[@]}"; do
    if have "$t"; then printf '  %s%-22s INSTALLED%s\n' "$c_grn" "$t" "$c_off"
    else               printf '  %s%-22s missing%s\n'   "$c_red" "$t" "$c_off"; fi
  done
  if [[ -x "$TOOLS_DIR/testssl.sh/testssl.sh" ]]; then
    printf '  %s%-22s INSTALLED%s\n' "$c_grn" "testssl.sh" "$c_off"
  else
    printf '  %s%-22s missing%s\n' "$c_red" "testssl.sh" "$c_off"
  fi
  printf '\n%sDone. Open a new shell (or: source ~/.zshrc) so pipx/go bins are on PATH.%s\n' "$c_blu" "$c_off"
}

# ---- run --------------------------------------------------------------------
main() {
  info "EthicalH toolkit bootstrap — repo: $REPO_ROOT"
  info "skip flags: APT=$SKIP_APT PIPX=$SKIP_PIPX GO=$SKIP_GO MSF=$SKIP_MSF DOCKER=$SKIP_DOCKER PEAS=$SKIP_PEAS AUDIT=$SKIP_AUDIT"
  apt_base
  pipx_tools
  go_tools
  metasploit
  bloodhound_gui
  peas
  wordlists
  audit_tools
  manual_notes
  summary
}
main "$@"

#!/usr/bin/env bash
# Mylo Core standalone bootstrap — safe to run as `curl -fsSL <url> | bash`.
# It clones the repo into ~/.mylo, builds a venv, installs the package and
# puts `mylo` on PATH. It does not assume the repo is already cloned.
set -euo pipefail

# Keep install temp space out of a full /tmp
export TMPDIR="${MYLO_TMPDIR:-$HOME/.tmp}"
mkdir -p "$TMPDIR"

# Fill this in once the fork is public (or set MYLO_REPO_URL at run time).
DEFAULT_REPO_URL="https://github.com/Mylo-m/mylo-core.git"
MYLO_REPO_URL="${MYLO_REPO_URL:-$DEFAULT_REPO_URL}"
MYLO_REF="${MYLO_REF:-main}"
INSTALL_DIR="${MYLO_INSTALL_DIR:-$HOME/.mylo}"
BIN_DIR="${MYLO_BIN_DIR:-$HOME/.local/bin}"
DRY_RUN=0

for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=1 ;;
    -h|--help)
      echo "Usage: bash get-mylo.sh [--dry-run]"
      echo "  MYLO_REPO_URL  git repo (default: the placeholder above)"
      echo "  MYLO_REF       branch/tag (default: main)"
      echo "  MYLO_INSTALL_DIR  (default: ~/.mylo)"
      exit 0 ;;
    *) echo "Unknown argument: $arg" >&2; exit 2 ;;
  esac
done

log() { printf '[mylo] %s\n' "$*"; }
die() { printf '[mylo] ERROR: %s\n' "$*" >&2; exit 1; }

# --- OS / architecture detection (fail safe, no silent wrong binary) ---
OS_RAW="$(uname -s)"
ARCH_RAW="$(uname -m)"
case "$OS_RAW" in
  Linux) OS="linux" ;;
  Darwin) OS="macos" ;;
  MINGW*|MSYS*|CYGWIN*)
    die "Windows detected. This bash installer is for Linux/WSL/macOS. Use WSL or the upcoming PowerShell installer." ;;
  *) die "Unsupported OS: $OS_RAW (supported: Linux, macOS, WSL)" ;;
esac

case "$ARCH_RAW" in
  x86_64|amd64) ARCH="amd64" ;;
  aarch64|arm64) ARCH="arm64" ;;
  *) die "Unsupported architecture: $ARCH_RAW (supported: amd64, arm64)" ;;
esac

WSL=0
if [ -r /proc/version ] && grep -qiE 'microsoft|wsl' /proc/version 2>/dev/null; then
  WSL=1
fi

log "detected: $OS/$ARCH${WSL:+ wsl}"

# --- prerequisites ---
for cmd in git python3; do
  command -v "$cmd" >/dev/null 2>&1 || die "Missing prerequisite: $cmd (install git and Python 3.11+)"
done

python3 - <<'PY' || die "Python 3.11+ required (found $(python3 --version 2>&1))"
import sys
sys.exit(0 if sys.version_info >= (3, 11) else 1)
PY

if [ -z "${MYLO_REPO_URL:-}" ] || printf '%s' "$MYLO_REPO_URL" | grep -q 'OWNER/'; then
  die "Set MYLO_REPO_URL to your public Mylo Core repo, or replace DEFAULT_REPO_URL in this script."
fi

log "repo: $MYLO_REPO_URL ($MYLO_REF)"
log "install dir: $INSTALL_DIR"

if [ "$DRY_RUN" = "1" ]; then
  cat <<EOF
[mylo] dry run — no changes made.
  1. clone/fetch $MYLO_REPO_URL ($MYLO_REF) -> $INSTALL_DIR
  2. create venv: $INSTALL_DIR/.venv
  3. pip install -e $INSTALL_DIR
  4. link $BIN_DIR/mylo -> $INSTALL_DIR/.venv/bin/mylo
  5. ensure $BIN_DIR is on PATH
EOF
  exit 0
fi

# --- fetch source ---
if [ -d "$INSTALL_DIR/.git" ]; then
  log "updating existing checkout"
  git -C "$INSTALL_DIR" fetch --depth 1 origin "$MYLO_REF"
  git -C "$INSTALL_DIR" checkout --detach "FETCH_HEAD"
else
  log "cloning"
  git clone --depth 1 --branch "$MYLO_REF" "$MYLO_REPO_URL" "$INSTALL_DIR"
fi

# --- virtualenv and install (outside the clone so the repo stays clean) ---
VENV_DIR="${MYLO_VENV_DIR:-$HOME/.mylo-venv}"
if [ ! -x "$VENV_DIR/bin/pip" ]; then
  log "creating virtualenv: $VENV_DIR"
  rm -rf "$VENV_DIR"
  python3 -m venv "$VENV_DIR"
else
  log "reusing virtualenv: $VENV_DIR"
fi
log "installing Mylo Core"

"$VENV_DIR/bin/python" -m pip install --quiet --upgrade pip

"$VENV_DIR/bin/pip" install --quiet -e "$INSTALL_DIR"
# Keep the clone clean: regenerate-free metadata restored after editable install.
git -C "$INSTALL_DIR" checkout -- mylo_core.egg-info/PKG-INFO mylo_core.egg-info/SOURCES.txt 2>/dev/null || true

# --- expose mylo on PATH ---
mkdir -p "$BIN_DIR"
ln -sf "$VENV_DIR/bin/mylo" "$BIN_DIR/mylo"

for rc in "$HOME/.bashrc" "$HOME/.zshrc"; do
  [ -f "$rc" ] || continue
  if ! grep -q 'Mylo Core bin' "$rc" 2>/dev/null; then
    printf '\n# Mylo Core bin\nexport PATH="%s/bin:$PATH"\n' "$HOME" >> "$rc"
    log "updated $rc"
  fi
done

log "done. Run 'mylo --version' or open a new terminal (PATH: $BIN_DIR)."

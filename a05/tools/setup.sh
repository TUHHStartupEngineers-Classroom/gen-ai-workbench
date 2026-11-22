#!/usr/bin/env bash
# setup.sh: installs Python 3 with pandas and matplotlib in your Codespace,
# so that the agent can run its analysis script with plain "python3".
#
# Usage (from the repository root):
#   bash a05/tools/setup.sh
#
# Safe to run again: if everything is installed already, it only checks.
# The last line must be:  Python ready
#
# Why apt and not pip: Ubuntu blocks "pip install" into the system Python
# ("externally managed environment"); the Ubuntu packages avoid that.

set -uo pipefail

PACKAGES="python3 python3-pandas python3-matplotlib"

err() { printf '\033[31mError:\033[0m %s\n' "$1" >&2; }

imports_ok() { python3 -c "import pandas, matplotlib" >/dev/null 2>&1; }

finish() {
  if python3 -c "import pandas, matplotlib; print('Python ready')"; then
    exit 0
  fi
  err "Python is installed, but pandas or matplotlib cannot be imported."
  echo "python3 used: $(command -v python3 || echo none)" >&2
  echo "Run this script once more. If it still fails, ask the instructor and show this screen." >&2
  exit 1
}

# 1. Already installed? Then only check.
if command -v python3 >/dev/null 2>&1 && imports_ok; then
  echo "pandas and matplotlib are already installed."
  finish
fi

# 2. Can we install packages here?
if ! command -v apt-get >/dev/null 2>&1; then
  err "apt-get not found. This script is meant for your GitHub Codespace (Ubuntu)."
  echo "Run it in the Codespace terminal, not on your own computer." >&2
  exit 1
fi

if [ "$(id -u)" -eq 0 ]; then
  SUDO=""
elif command -v sudo >/dev/null 2>&1 && sudo -n true 2>/dev/null; then
  SUDO="sudo"
else
  err "Installing packages needs administrator rights (sudo without a password)."
  echo "In a GitHub Codespace this works by default. Check that you are in the Codespace terminal." >&2
  exit 1
fi

log="$(mktemp)"
trap 'rm -f "$log"' EXIT

echo "Installing Python, pandas and matplotlib (about 1-2 minutes) ..."

# A warning about a third-party package list must not stop the install,
# so a failed update is reported but not fatal.
if ! $SUDO env DEBIAN_FRONTEND=noninteractive apt-get -o DPkg::Lock::Timeout=120 -qq update >"$log" 2>&1; then
  echo "Note: the package list update reported a problem; trying the install anyway."
fi

if ! $SUDO env DEBIAN_FRONTEND=noninteractive apt-get -o DPkg::Lock::Timeout=120 -qq -y install $PACKAGES >>"$log" 2>&1; then
  err "The installation failed. The last lines of the installer output:"
  tail -n 15 "$log" >&2
  echo >&2
  echo "Check your internet connection and run the script again:  bash a05/tools/setup.sh" >&2
  exit 1
fi

echo "Installed. Checking the import (the first time takes a few seconds) ..."
finish

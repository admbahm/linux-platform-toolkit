#!/usr/bin/env bash
set -euo pipefail

if ! command -v brew >/dev/null 2>&1; then
  echo "[SKIP] Homebrew is not installed"
  exit 3
fi

if ! brew --version; then
  echo "[WARN] Homebrew could not report its version" >&2
  exit 1
fi

# Disable the automatic update to keep this check read-only.
if ! HOMEBREW_NO_AUTO_UPDATE=1 brew outdated --verbose; then
  echo "[WARN] Homebrew could not check outdated packages" >&2
  exit 1
fi

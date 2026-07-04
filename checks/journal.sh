#!/usr/bin/env bash
set -euo pipefail

if ! command -v journalctl >/dev/null 2>&1; then
  echo "[SKIP] journalctl is not installed"
  exit 3
fi

echo "Journal disk usage:"
if ! journalctl --disk-usage; then
  echo "[WARN] journalctl could not read journal usage" >&2
  exit 1
fi

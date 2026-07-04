#!/usr/bin/env bash
set -euo pipefail

if ! command -v apt >/dev/null 2>&1 || ! command -v dpkg >/dev/null 2>&1; then
  echo "[SKIP] APT and dpkg are not both installed"
  exit 3
fi

echo "APT package database audit:"
if ! audit_output="$(dpkg --audit)"; then
  echo "[WARN] dpkg could not audit the package database" >&2
  exit 1
fi
if [[ -n $audit_output ]]; then
  printf '%s\n' "$audit_output" >&2
  echo "[WARN] dpkg reported package database problems" >&2
  exit 1
fi
echo "No partially installed or inconsistent packages reported"

echo
echo "Upgradable packages from the local cache (apt update is not run):"
if ! apt list --upgradable 2>/dev/null; then
  echo "[WARN] APT could not read upgrade information" >&2
  exit 1
fi

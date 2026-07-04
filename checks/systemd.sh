#!/usr/bin/env bash
set -euo pipefail

if ! command -v systemctl >/dev/null 2>&1; then
  echo "[SKIP] systemctl is not installed"
  exit 3
fi

system_state="$(systemctl is-system-running 2>/dev/null || true)"
if [[ -z $system_state ]]; then
  echo "[WARN] systemctl could not report the system state" >&2
  exit 1
fi
printf 'System state: %s\n' "$system_state"

warning=0
if [[ $system_state != "running" ]]; then
  printf '[WARN] systemd state is %s\n' "$system_state" >&2
  warning=1
fi

if ! failed_units="$(systemctl --failed --no-legend --plain 2>/dev/null)"; then
  echo "[WARN] systemctl could not query failed units" >&2
  exit 1
fi
if [[ -n $failed_units ]]; then
  printf '%s\n' "$failed_units"
  echo "[WARN] Failed systemd units found" >&2
  warning=1
else
  echo "No failed systemd units"
fi

exit "$warning"

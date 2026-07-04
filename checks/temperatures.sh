#!/usr/bin/env bash
set -euo pipefail

if command -v sensors >/dev/null 2>&1; then
  if ! sensors; then
    echo "[WARN] sensors could not read temperatures" >&2
    exit 1
  fi
  exit 0
fi

found=0
for input in /sys/class/thermal/thermal_zone*/temp; do
  [[ -r $input ]] || continue
  zone="${input%/temp}"
  [[ -r ${zone}/type ]] || continue

  type="$(<"${zone}/type")"
  raw="$(<"$input")"
  [[ $raw =~ ^-?[0-9]+$ ]] || continue

  awk -v type="$type" -v raw="$raw" \
    'BEGIN { printf "%s: %.1f C\n", type, raw / 1000 }'
  found=1
done

if (( found == 0 )); then
  echo "[SKIP] No temperature source is available"
  exit 3
fi

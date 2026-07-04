#!/usr/bin/env bash
set -euo pipefail

readonly warn_percent="${DISK_WARN_PERCENT:-85}"
if [[ ! $warn_percent =~ ^[0-9]+$ ]] || (( warn_percent < 1 || warn_percent > 100 )); then
  echo "[ERROR] DISK_WARN_PERCENT must be an integer from 1 to 100" >&2
  exit 2
fi

if ! disk_output="$(df -hP -x tmpfs -x devtmpfs)"; then
  echo "[WARN] df could not read filesystem usage" >&2
  exit 1
fi
printf '%s\n' "$disk_output"

warning=0
while read -r filesystem _ _ _ capacity mountpoint; do
  [[ $filesystem == "Filesystem" ]] && continue
  usage="${capacity%%%}"
  if [[ $usage =~ ^[0-9]+$ ]] && (( usage >= warn_percent )); then
    printf '[WARN] %s is %s full (threshold: %s%%)\n' \
      "$mountpoint" "$capacity" "$warn_percent" >&2
    warning=1
  fi
done <<<"$disk_output"

exit "$warning"

#!/usr/bin/env bash
set -euo pipefail

if ! command -v nvidia-smi >/dev/null 2>&1; then
  echo "[SKIP] nvidia-smi is not installed"
  exit 3
fi

query="index,name,driver_version,temperature.gpu,utilization.gpu,memory.used,memory.total,power.draw"
if ! nvidia-smi --query-gpu="$query" --format=csv; then
  echo "[WARN] nvidia-smi could not query GPU status" >&2
  exit 1
fi

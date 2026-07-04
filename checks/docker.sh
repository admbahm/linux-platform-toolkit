#!/usr/bin/env bash
set -euo pipefail

if ! command -v docker >/dev/null 2>&1; then
  echo "[SKIP] Docker CLI is not installed"
  exit 3
fi

if ! docker info >/dev/null 2>&1; then
  echo "[WARN] Docker daemon is unavailable or inaccessible" >&2
  exit 1
fi
if ! docker version --format 'Client: {{.Client.Version}}  Server: {{.Server.Version}}'; then
  echo "[WARN] Docker could not report version information" >&2
  exit 1
fi
if ! docker system df; then
  echo "[WARN] Docker could not report disk usage" >&2
  exit 1
fi

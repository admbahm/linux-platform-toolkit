#!/usr/bin/env bash
set -euo pipefail

if ! command -v ollama >/dev/null 2>&1; then
  echo "[SKIP] Ollama is not installed"
  exit 3
fi

if ! ollama --version; then
  echo "[WARN] Ollama could not report its version" >&2
  exit 1
fi
# Model names may be sensitive when captured output is shared.
if ! ollama list; then
  echo "[WARN] Ollama service is unavailable" >&2
  exit 1
fi

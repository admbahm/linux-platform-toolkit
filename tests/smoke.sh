#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "${BASH_SOURCE[0]%/*}/.." && pwd)"
readonly ROOT_DIR
readonly RUNNER="${ROOT_DIR}/bin/ai-rig-check"
readonly FIXTURE_BIN="${ROOT_DIR}/tests/fixtures/bin"

run_check() {
  local expected_status=$1
  shift

  set +e
  output="$("$@" 2>&1)"
  status=$?
  set -e

  if (( status != expected_status )); then
    printf 'Expected exit %d, got %d:\n%s\n' \
      "$expected_status" "$status" "$output" >&2
    exit 1
  fi
}

run_check 0 env PATH="$FIXTURE_BIN" "$BASH" "$RUNNER" gpu
[[ $output == *"[PASS] gpu"* ]]

run_check 1 env PATH="$FIXTURE_BIN" "$BASH" "$RUNNER" docker ollama
[[ $output == *"[WARN] Docker daemon is unavailable or inaccessible"* ]]
[[ $output == *"[WARN] Ollama service is unavailable"* ]]
[[ $output == *"Completed with 2 issue(s)."* ]]

run_check 0 env PATH="/nonexistent" "$BASH" "$RUNNER" brew
[[ $output == *"[SKIP] Homebrew is not installed"* ]]

run_check 3 env PATH="/nonexistent" "$BASH" "${ROOT_DIR}/checks/brew.sh"
[[ $output == *"[SKIP] Homebrew is not installed"* ]]

run_check 2 "$BASH" "$RUNNER" unknown-check
[[ $output == *"[ERROR] Unknown check: unknown-check"* ]]

echo "Smoke test passed"

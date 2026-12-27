#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="${PROJECT_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)}"
cd "$PROJECT_DIR"

if [[ -z "${CAPTURE_URL:-}" || -z "${CAPTURE_DIR:-}" ]]; then
  echo 'CAPTURE_URL and CAPTURE_DIR must both be set.' >&2
  exit 1
fi
if [[ -z "${RUNTIME_DIR:-}" || ! -f "$RUNTIME_DIR/scripts/default-capture.mjs" ]]; then
  echo 'RUNTIME_DIR must point to the runtime scripts directory.' >&2
  exit 1
fi

export CAPTURE_STRICT="${CAPTURE_STRICT:-1}"
export CAPTURE_READY_SELECTOR="${CAPTURE_READY_SELECTOR:-canvas}"

printf '[timing] capture desktop and mobile from %s\n' "$CAPTURE_URL"
/usr/bin/time -p node "$RUNTIME_DIR/scripts/default-capture.mjs"

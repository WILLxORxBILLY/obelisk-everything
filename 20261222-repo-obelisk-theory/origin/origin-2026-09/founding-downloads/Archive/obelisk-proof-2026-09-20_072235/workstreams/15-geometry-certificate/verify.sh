#!/bin/bash
set -u -o pipefail

ROOT="/Users/founder/exports/obelisk-proof-2026-09-20_072235"
OUT="$ROOT/workstreams/15-geometry-certificate"
PROJECT="$ROOT/workstreams/12-real-analysis-certificate/mathlib4"
LEAN="$ROOT/workstreams/07-formal/toolchain/lean-4.34.0-darwin_aarch64/bin/lake"
SOURCE="$OUT/Certificate.lean"
LOG="$OUT/verifier.log"

: > "$LOG"
printf 'verification_start=%s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" | tee -a "$LOG"
printf 'source=%s\nproject=%s\n' "$SOURCE" "$PROJECT" | tee -a "$LOG"

# Reject prohibited proof escapes as tokens/declarations, while allowing
# diagnostic commands such as `#print axioms theoremName`.
if /usr/bin/grep -En '(^|[^[:alnum:]_])(sorry|admit|native_decide)([^[:alnum:]_]|$)|^[[:space:]]*axiom[[:space:]]' "$SOURCE" | tee -a "$LOG"; then
  printf 'forbidden_token_scan=FAIL\n' | tee -a "$LOG"
  exit 2
else
  printf 'forbidden_token_scan=PASS\n' | tee -a "$LOG"
fi

(
  cd "$PROJECT" || exit 90
  "$LEAN" env lean "$SOURCE"
) 2>&1 | tee -a "$LOG"
status=${PIPESTATUS[0]}
printf 'lean_exit=%s\n' "$status" | tee -a "$LOG"
printf 'verification_end=%s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" | tee -a "$LOG"
exit "$status"

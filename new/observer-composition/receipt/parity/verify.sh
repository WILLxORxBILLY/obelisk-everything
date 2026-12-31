#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' Star.lean; then exit 1; fi
result=$(lean -j2 -DwarningAsError=true Star.lean)
printf '%s\n' "$result"
test "$(printf '%s\n' "$result" | grep -c "^'Star\.")" = 13
if grep -q 'sorryAx' <<<"$result"; then exit 1; fi

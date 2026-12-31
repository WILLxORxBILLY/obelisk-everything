#!/usr/bin/env bash
set -euo pipefail
export LEAN_PATH="$1"
(
 cd source/blueprint
 for name in Geometry Counting Bank Field Capture; do
     lean -o "$LEAN_PATH/$name.olean" "$name.lean"
 done
)
lean source/origin/Frontier.lean
lean Action.lean

#!/bin/sh
# Compile one Lean file against the library already built in the main checkout,
# reading it only (agent-written; tracker #163). Nothing is written outside the
# directory of the file given. Usage: sh leancheck.sh path/to/File.lean
# Exit status 0 and no "error" lines means the file checks.
M=/Users/will/Developer/obelisk/theory/proofs/lean/.lake
LP=""
for d in "$M"/packages/*/.lake/build/lib/lean "$M"/build/lib/lean; do
  [ -d "$d" ] && LP="$LP:$d"
done
LP="${LP#:}"
f="$1"
cd "$(dirname "$f")" && LEAN_PATH="$LP" /Users/will/.elan/bin/lean "$(basename "$f")"

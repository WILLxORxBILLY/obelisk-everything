#!/bin/bash
# Usage from this folder: bash replay.sh
set -euo pipefail
: "${REPO:?Git clone with the pinned Holdout packet}" "${M:?built mathlib}" "${BIN:?obelisk-lang executable}" "${KERNEL:?native kernel objects}"
run_study_check() {
  local script="$1" expected="$2"
  shift 2
  python3 -IB "$script.py" "$@" | diff -u "$expected.log" -
  echo "PASS $script.py = $expected.log"
}
check_native_study() {
  (cd native
   run_study_check verify verify "$BIN" --kernel "$KERNEL"
   run_study_check run run "$BIN"
   run_study_check unit unit "$BIN"
   run_study_check audit audit)
}
check_compiler_study() {
  run_study_check source source "$REPO"
  for name in normal bill pack; do run_study_check "$name" "$name" "$BIN"; done
  for name in paths atlas render; do run_study_check "$name" "$name"; done
}
run_study_check verify rebuild "$M" & proofs=$!
check_native_study & native=$!
check_compiler_study & compiler=$!
result=0
for pid in "$proofs" "$native" "$compiler"; do wait "$pid" || result=1; done
exit "$result"

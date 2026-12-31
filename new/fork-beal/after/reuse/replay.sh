#!/bin/bash
# Usage from this folder: bash replay.sh
set -euo pipefail
: "${REPO:?Git clone with the two pinned packets}" "${M:?built mathlib}" "${BIN:?obelisk-lang executable}" "${KERNEL:?native kernel objects}"
run_study_check() {
  local script="$1" expected="$2"
  shift 2
  python3 -IB "$script.py" "$@" | diff -u "$expected.log" -
  echo "PASS $script.py = $expected.log"
}
check_native_study() {
  (cd native
   run_study_check verify verify "$BIN" --kernel "$KERNEL"
   run_study_check run route "$BIN"
   run_study_check scalar scalar "$BIN")
  (cd tester
   run_study_check verify verify "$BIN" --kernel "$KERNEL"
   run_study_check audit audit "$BIN")
  run_study_check install install "$BIN"
}
check_scalar_study() {
  run_study_check source source "$REPO"
  (cd hard && run_study_check switch switch)
  for name in acquire compiler gap receiver atlas render; do
    run_study_check "$name" "$name"
  done
}
run_study_check verify rebuild "$M" & proofs=$!
check_native_study & native=$!
check_scalar_study & scalar=$!
result=0
for pid in "$proofs" "$native" "$scalar"; do wait "$pid" || result=1; done
exit "$result"

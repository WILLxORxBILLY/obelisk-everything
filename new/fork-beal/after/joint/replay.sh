#!/bin/bash
# Execute from new/fork-beal/after/joint. No write flags or network access.
set -euo pipefail
: "${REPO:?clone containing source objects}" "${M:?built mathlib checkout}" "${BIN:?obelisk-lang executable}"
run_joint_check() {
  local script="$1" log="$2"
  shift 2
  python3 -IB "$script.py" "$@" | diff -u "$log.log" -
  echo "PASS $script.py = $log.log"
}
run_joint_check source source "$REPO"
for script in census feedback emit kernel; do run_joint_check "$script" "$script"; done
run_joint_check verify rebuild "$M" & lean_pid=$!
run_joint_check native native "$BIN" & cli_pid=$!
run_joint_check paid/check paid/check & paid_pid=$!
audit_peers() {
  run_joint_check common/peer common/peer "$REPO" "$BIN"
  run_joint_check common/bill common/bill
  run_joint_check common/clock common/clock "$REPO"
}
audit_peers & peers_pid=$!
result=0
for pid in "$lean_pid" "$cli_pid" "$paid_pid" "$peers_pid"; do wait "$pid" || result=1; done
test "$result" -eq 0
run_joint_check atlas atlas
run_joint_check render render
echo "PASS Report 19"

#!/usr/bin/env bash
# From new/fork-beal/after/controller22. Read-only replay, no generation flags.
set -euo pipefail
: "$REPO" "$BIN" "$M" "$SWIFTC"
verify_controller22() {
    local script="$1" log="$2"
    shift 2
    python3 -IB "$script.py" "$@" | diff -u "$log.log" -
}
sha256sum --quiet --check SHA256SUMS
verify_controller22 pins pins "$REPO"
verify_controller22 model model
verify_controller22 proof proof
echo 'PASS pins, 231 prefixes, 85 residuals, symmetry, orientation, degree and rank witnesses'
(cd formal; verify_controller22 verify rebuild "$M"; verify_controller22 denial denial; verify_controller22 anchor anchor "$BIN"
 cd ../depth; verify_controller22 verify rebuild "$M") & lp=$!
(cd core; verify_controller22 core core "$REPO" "$BIN" "$SWIFTC") & cp=$!
(verify_controller22 synth synth; verify_controller22 execute execute "$BIN"; verify_controller22 flags flags "$BIN") & np=$!
(cd sweep; verify_controller22 sweep sweep) & sp=$!
(cd atlas;verify_controller22 build build;verify_controller22 render render
 cd ../circuit;verify_controller22 build build;verify_controller22 render render
 cd ..;verify_controller22 explorer explorer
 cd ../closure21/frontier; verify_controller22 check check force-four.inc
 cd four;verify_controller22 verify verify "$BIN")
echo 'PASS matrix, CAD, linked prices, four-row endpoint and recovery controls'
wait "$sp"
echo 'PASS 3145728 normalized translations, rank distributions and minima'
wait "$lp"
echo 'PASS 34 Lean declaration reports, all-name denial argument and punctured-cube native controls'
wait "$cp"
echo 'PASS original Swift finite and applyDecision, native profiles and minimal horizon'
wait "$np"
echo 'PASS 14 synthesized circuits, native / reversed, 16170 HDL feedback cases, optimal flags and toggle'
sha256sum --quiet --check SHA256SUMS
echo 'PASS unchanged Report 22 bundle'

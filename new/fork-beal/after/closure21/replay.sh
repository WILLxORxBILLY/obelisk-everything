#!/usr/bin/env bash
# Run here. All executable checks compare retained evidence, without generation flags.
set -euo pipefail
: "$REPO" "$BIN" "$M" "$SWIFTC"
verify_report21() {
    local script="$1" log="$2"
    shift 2
    python3 -IB "$script.py" "$@" | diff -u "$log.log" -
}
verify_report21 sources sources "$REPO"
echo 'PASS pinned sources, support and definitions'
(cd formal && verify_report21 verify rebuild "$M") & lean1=$!
(cd linear && verify_report21 verify rebuild "$M" && verify_report21 check check) & lean2=$!
verify_report21 autonomy autonomy "$BIN" & auto=$!
(
    verify_report21 core/replay core/replay "$REPO" "$BIN" "$SWIFTC"
) & swift=$!
(
    verify_report21 search search && verify_report21 native native "$BIN" &&
    verify_report21 prefix prefix "$BIN" &&
    verify_report21 colors colors "$BIN" && verify_report21 tape tape "$BIN" &&
    (cd transfer && verify_report21 check check "$REPO" "$BIN")
) & native=$!
result=0
for pid in "$lean1" "$lean2" "$auto" "$swift" "$native";do wait "$pid" || result=1;done
test "$result" -eq 0
echo 'PASS historical Swift, native judgments with negative twins, Lean proofs, finite optimality and source synthesis'
verify_report21 atlas atlas
verify_report21 render render
echo 'PASS seven offline plates and interaction checks'
echo 'PASS Report 21'

#!/usr/bin/env bash
# Execute in new/fork-beal/after/dynamic23, without refreshing any evidence.
set -euo pipefail
: "${REPO:?provide pinned Git objects}" "${BIN:?native CLI}" "${M:?mathlib}" "${SWIFTC:?Swift compiler}"
compare_report23() {
    local file="$1" log="$2"
    shift 2
    python3 -IB "$file.py" "$@" | diff -u "$log.log" -
}
sha256sum --quiet -c SHA256SUMS
compare_report23 audit audit "$REPO"
echo 'PASS source pins, quota and matroid replays'
(cd formal; compare_report23 verify source "$REPO" "$M") & lean_job=$!
(cd finite; compare_report23 verify verify "$BIN"; compare_report23 profiles profiles
 compare_report23 repack repack; compare_report23 original original "$REPO" "$SWIFTC"
 compare_report23 root root "$REPO" "$SWIFTC") & finite_job=$!
(compare_report23 graph graph test
 python3 -IB graph.py generate 2 1 1000 0 | python3 -IB graph.py C | python3 -IB -c 'import sys;sys.set_int_max_str_digits(0);s=input();assert len(s)==5423 and int(s)==(8**6005>>2)'
 compare_report23 flagcheck flagcheck) & graph_job=$!
(compare_report23 history history "$BIN"; compare_report23 check check "$BIN"
 compare_report23 panel panel "$BIN" "$REPO"
 compare_report23 moving moving "$BIN";compare_report23 moving_net moving_net "$BIN") & native_job=$!
(cd atlas;compare_report23 build build;compare_report23 render render)
compare_report23 render render
echo 'PASS atlas, checked plates and interactions'
wait "$native_job"
echo 'PASS 85 native judgments and opposite controls on the shared columns, panels and root actor'
wait "$graph_job"
echo 'PASS 727 edge orders, 78 graph instances, 5423-digit C and all chain fibres through six'
wait "$finite_job"
echo 'PASS 42 additional native judgments and opposite controls, repack exclusion, Swift repair and decision graphs'
wait "$lean_job"
echo 'PASS 20 upstream modules from source, three new modules and 19 Lean dependency checks'
sha256sum --quiet -c SHA256SUMS
echo 'PASS unchanged Report 23 package'

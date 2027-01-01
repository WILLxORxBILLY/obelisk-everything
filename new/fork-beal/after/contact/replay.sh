#!/usr/bin/env bash
# Execute from this directory. No network, source rewrites or cached study objects.
set -euo pipefail
: "${REPO:?clone containing pinned git objects}" "${M:?built mathlib checkout}" "${BIN:?native CLI}"
check_contact() {
    local script="$1" file="$2"
    shift 2
    python3 -IB "$script.py" "$@" | diff -u "$file.log" -
}
python3 -IB emit.py
check_contact contact contact
echo 'PASS compiled sources, exact signed grid and all positive second pairs'
check_contact source source "$REPO" & peer=$!
check_contact native native "$BIN" & cli=$!
check_contact semantic/check semantic/check "$REPO" "$BIN" "$M" & words=$!
proofs() {
    check_contact verify rebuild "$M" || return 1
    (cd fixtures && check_contact replay replay "$REPO" "$BIN")
}
proofs & formal=$!
result=0
for pid in "$peer" "$cli" "$words" "$formal";do wait "$pid" || result=1;done
test "$result" -eq 0
echo 'PASS upstream JS, native, word boundary, Lean, PairFold and polarity controls'
check_contact atlas atlas
check_contact render render
echo 'PASS atlas, figures and interaction tests'
echo 'PASS Report 20'

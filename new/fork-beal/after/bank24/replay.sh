#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${REPO:?git source}" "${BIN:?native CLI}" "${SWIFTC:?Swift compiler}" "${M:?built mathlib}"
sha256sum --quiet -c SHA256SUMS
verify_bank24(){
  local file="$1" log="$2"
  shift 2
  python3 -IB "$file.py" "$@" |diff -u "$log.log" -
}
verify_bank24 pins pins "$REPO"
echo "PASS pins and parser"
(verify_bank24 standard ../../standard/replay "$REPO" "$M") & archive=$!
(cd bench; verify_bank24 verify verify "$REPO"; verify_bank24 emit emit test; verify_bank24 kernel kernel "$REPO" "$M") & bench=$!
(bash prune.sh; bash defect.sh; cd contrast; bash replay.sh) & formal=$!
(cd core; bash replay.sh)
verify_bank24 obtain obtain "$BIN"
verify_bank24 suffix suffix "$REPO" "$SWIFTC" "$BIN"
verify_bank24 early early test "$BIN"
verify_bank24 early_xor early_xor test
verify_bank24 test test "$BIN"
verify_bank24 translate translate test
verify_bank24 four four test "$BIN"
verify_bank24 defect defect
echo "PASS nine wirings, actual gates, native reversals, XOR recovery and signed scores"
(cd encoding; verify_bank24 verify verify "$REPO")
echo "PASS CNF formulas, witnesses, omission, recovery and all products"
for dir in core/atlas encoding/atlas; do
  (cd "$dir"; verify_bank24 build build; verify_bank24 render render)
done
verify_bank24 render render
echo "PASS all three browser views, integer tests and exact plates"
wait "$formal"
wait "$bench"
echo "PASS S4 and HC4 controls, five archived Lean modules"
wait "$archive"
echo "PASS 38 modules with the stated PanelReplay reconstruction"
sha256sum --quiet -c SHA256SUMS
echo "PASS Report 24 checksums before and after"

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${REPO:?git source}" "${BIN:?native CLI}" "${SWIFTC:?Swift compiler}" "${M:?built mathlib}"
sha256sum --quiet -c SHA256SUMS
(cd ../bank24;sha256sum --quiet -c SHA256SUMS)
check_prior(){
  (
    cd ../bank24
    python3 -IB pins.py "$REPO" | diff -u pins.log -
    (cd core; bash replay.sh)
    python3 -IB four.py test "$BIN" |diff -u four.log -
    bash defect.sh
    echo 'PASS previous pins, four-turn bank and defect lower bound'
  ) |diff -u previous.log -
  echo 'PASS previous pins, historical solver, force, reuse, compile, local signs and four-turn bill'
}
check_formal(){
  bash wedge/replay.sh
  bash slice/replay.sh
  bash closure.sh
}
check_prior & prior=$!
check_formal & formal=$!
(cd derivative;python3 -IB verify.py |diff -u verify.log -)
echo 'PASS three-site obstruction, deficient control and translations'
python3 -IB pair.py native "$BIN" |diff -u native.log -
python3 -IB pair.py full |diff -u full.log -
echo 'PASS 1,659 native products, 1,681 native inputs, full independent replay and five deletions'
python3 -IB checks.py "$BIN" |diff -u checks.log -
echo 'PASS retraction, kernel search, general compiler and native Lift'
python3 -IB palette.py |diff -u palette.log -
echo 'PASS many triples, dependent cycle, label codes and refusal'
python3 -IB request.py test "$BIN" |diff -u request.log -
echo 'PASS physical row products, native Requests, readout and illegal calls'
test "$(echo 1111110111111000010011001001111001100000100000100 | python3 -IB price.py price)" = 1659
test "$(echo 1100101 | python3 -IB request.py 5 0 1 1 2 0 2 |wc -w)" = 25
test "$(printf '1100101\n0\n'|python3 -IB price.py run)" = 0
bash atlas/replay.sh
wait "$formal"
wait "$prior"
sha256sum --quiet -c SHA256SUMS
(cd ../bank24;sha256sum --quiet -c SHA256SUMS)
echo 'PASS Report 25 and unchanged Report 24 manifests'

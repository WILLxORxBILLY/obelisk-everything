#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${REPO:?Git store including historical Swift sources}" "${SWIFTC:?Swift compiler}" "${BIN:?Obelisk CLI}"
FAST="${FAST:-$BIN}"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
sha256sum --quiet -c SHA256SUMS
if [[ "${1:-}" != --current ]];then
    bash ../rigid30/replay.sh >"$tmp/prior.log"
    diff -u prior.log "$tmp/prior.log"
    echo 'PASS Reports 24–30, original finite and native acquisition, bank and diagonal lift'
fi
python3 -IB core.py "$REPO" "$SWIFTC" |diff -u core.log -
tail -1 core.log
g++ -O3 -Wall -Wextra -std=c++17 rect.cpp -o "$tmp/rect"
python3 -IB data.py | "$tmp/rect" |diff -u rect.csv -
for x in 'Rect rect' 'Cross cross' 'single/Single single/lean' 'one/Four one/lean' 'two/Peel two/lean'; do
    read -r f l <<< "$x"
    lean -DwarningAsError=true "$f.lean"|diff -u "$l.log" -
    if grep -E 'sorryAx|^axiom |^opaque ' "$l.log" "$f.lean";then exit 1;fi
done
echo 'PASS five Lean files and 110 rectangle scans'
python3 -IB cross.py "$FAST" |diff -u native.log -
(cd single;python3 -IB check.py "$FAST"|diff -u check.log -)
(cd two;bash run.sh >"$tmp/two";python3 -IB controls.py "$FAST"|diff -u native.log -)
(cd one;bash run.sh >"$tmp/one";python3 -IB trans.py|diff -u trans.log -;python3 -IB controls.py "$FAST"|diff -u native.log -)
echo 'PASS eight native programs, 49 judgments with 49 failed reversals, single and coupled reductions'
python3 -IB ledger.py |diff -u ledger.log -
python3 -IB atlas.py
sha256sum --quiet -c SHA256SUMS
echo 'PASS Report 31 manifest'

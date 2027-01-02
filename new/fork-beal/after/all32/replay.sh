#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${REPO:?Git store of pinned Swift sources}" "${SWIFTC:?absolute Swift compiler}" "${BIN:?absolute Obelisk CLI}"
FAST="${FAST:-$BIN}"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
sha256sum --quiet -c SHA256SUMS
if [[ "${1:-}" != --current ]];then
    bash ../close31/replay.sh >"$tmp/prior.log"
    diff -u prior.log "$tmp/prior.log"
    echo 'PASS original acquisition, prior Reports 24–31 including two fives'
fi
python3 -IB core.py "$REPO" "$SWIFTC" |diff -u core.log -
tail -1 core.log
(cd fraction;python3 -IB audit.py|diff -u audit.log -)
for name in mixing emit minors threshold; do
    python3 -IB "$name.py"|diff -u "$name.log" -
    tail -1 "$name.log"
done
(cd layers;python3 -IB grow.py|diff -u grow.log -)
echo 'PASS unbounded family controls t=4..12'
for x in 'Cone cone' 'Loop loop' 'layers/Grow layers/lean' 'polar/Polar polar/lean';do
    read -r f l <<<"$x"
    lean -DwarningAsError=true "$f.lean"|diff -u "$l.log" -
    if grep -E 'sorryAx|^axiom |^opaque |native_decide|_native' "$l.log" "$f.lean";then exit 1;fi
done
echo 'PASS four Lean dependency logs'
python3 -IB execute.py "$FAST"|diff -u native.log -
tail -2 native.log
(cd polar;python3 -IB check.py "$FAST" |diff -u check.log -)
echo 'PASS four native programs, 48 judgments and 48 failed reversals'
python3 -IB atlas.py
sha256sum --quiet -c SHA256SUMS
echo 'PASS Report 32 manifest'

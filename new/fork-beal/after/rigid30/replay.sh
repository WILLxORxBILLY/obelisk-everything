#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${REPO:?absolute Git object store}" "${BIN:?Rust CLI}" "${SWIFTC:?Swift compiler}"
FAST="${FAST:-$BIN}"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
sha256sum --quiet -c SHA256SUMS
if [[ "${1:-}" != --current ]]; then
  bash ../force29/replay.sh >"$tmp/previous"
  diff -u <(LC_ALL=C sort prior.log) <(LC_ALL=C sort "$tmp/previous")
  echo "PASS combined Reports 24–29 including original acquisition and diagonal bank"
fi
python3 -IB core.py "$REPO" "$SWIFTC" |diff -u core.log -
echo "PASS historical Swift Core and nine repaired graphs twice on 3240 actual addresses"
for p in "Sections lean" "Pressure pressure" "cap/Cap cap/lean" "one/Hyper one/lean" "planes/Weight planes/lean"; do
  read -r f log <<<"$p"
  lean -DwarningAsError=true "$f.lean" |diff -u "$log.log" -
  if grep -E 'sorryAx|^axiom |^opaque ' "$log.log" "$f.lean";then exit 1;fi
done
echo "PASS five Lean files"
(cd cap;python3 -IB check.py "$FAST"|diff -u check.log -)
(cd planes;python3 -IB check.py "$FAST"|diff -u check.log -
 python3 -IB three.py|diff -u three.log -)
(cd one;python3 -IB phase.py "$FAST"|diff -u phase.log -)
bash sub/replay.sh
python3 -IB section.py "$FAST"|diff -u section.log -
python3 -IB actual.py "$FAST"|diff -u actual.log -
echo "PASS 46 native judgments with rejected opposite polarities, five normal forms, rank-eleven error census and collision proofs"
python3 -IB profiles.py |diff -u profiles.log -
python3 -IB odd.py --all |diff -u odd.log -
for f in peel terminal; do
    g++ -std=c++17 -O3 -Wall -Wextra -pedantic "$f.cpp" -o "$tmp/$f"
done
"$tmp/peel" <peel.data >"$tmp/peel.csv" 2>"$tmp/peel.log"
diff -u peel.csv "$tmp/peel.csv"
diff -u peel.log "$tmp/peel.log"
python3 -IB odd.py --data|"$tmp/terminal"|diff -u terminal.log -
echo "PASS 125 residual profiles, 201 odd-flat witnesses, two-terminal tests and all five displacement exclusions"
python3 -IB atlas.py
sha256sum --quiet -c SHA256SUMS
echo "PASS Report 30 manifest"

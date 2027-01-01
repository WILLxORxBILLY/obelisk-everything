#!/bin/sh
# Both endpoints of the interpolation in the contact tube.
set -eu
cd "$(dirname "$0")"
o=$(realpath "$1");dest=$(pwd)
w=$(mktemp -d);trap 'rm -rf "$w"' EXIT
(cd ../../contact22/local;sh replay.sh "$o/fourteen") >"$w/lower"
cmp "$w/lower" ../../contact22/local/replay.log
(cd ../../contact22/local
for a in contact slope strip;do python3 -B "$a.py" "$o/eleven/kernel_all.json" "$w";done
g++ -std=c++17 -O3 -fno-fast-math -frounding-math -ffp-contract=off -fno-math-errno faces.cpp -o "$w/faces"
for tag in same opp other;do "$w/faces" "$w/$tag.w" <"$w/$tag.dat" >"$w/$tag.log";cat "$w/$tag.log";done) >"$w/upper"
cmp "$w/upper" contact.log
python3 -B local.py "$w" "$w/contact"
for n in same opp other;do gzip -cd contact/$n.w.gz|cmp - "$w/$n.w";done
cmp contact/local.csv "$w/contact/local.csv"
python3 -B orbit.py "$o" "$w/orbit"
cmp orbit.csv "$w/orbit"
lean -j1 Payment.lean >"$w/lean.log";cmp lean.log "$w/lean.log"
echo "Directed contacts, weakest leaves, exact orbit and Lean checked"

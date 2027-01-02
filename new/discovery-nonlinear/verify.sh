#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
build=$(realpath "${1:?absolute path to pinned build}")
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang" CORE="$build/finite"
export PYTHONPATH=.:../discovery-free:../discovery-care:../discovery-speed:../discovery-compact:../discovery-marker:../force-discovery:../discovery-self
export F=../discovery-marker/machine/raw.bin
d=$(mktemp -d)
echo "$d"
sha256sum --quiet -c SHA256SUMS
cmp kit/raw.bin "$F"
python3 -B bill.py | diff -u bill.json -
python3 -B portable.py "$d/build.py"
cmp kit/build.py "$d/build.py"
python3 -I -S "$d/build.py" kit/raw.bin "$d/built"
cmp final/tree.h "$d/built/tree.h"
python3 -B challenge.py "$F" "$d/audit.json"
cmp audit.json "$d/audit.json"
lean Boundary.lean | diff -u Boundary.log -
OUT="$d/evidence" python3 -B width.py "$F"
diff -qr evidence "$d/evidence"
OUT="$d/native" python3 -B verify_native.py
diff -qr native "$d/native"
for pair in "pilot pilot1" "second pilot2" "third pilot3" "race final";do
    read -r p name <<< "$pair"
    mkdir "$d/$name"
    OUT="$d/$name" python3 -B "$p.py"
    for h in "$name"/*.h; do cmp "$h" "$d/$h"; done
done
cmp final/assembly.txt "$d/final/assembly.txt"
python3 -B plot.py
sha256sum --quiet -c SHA256SUMS
echo 'Replay complete'

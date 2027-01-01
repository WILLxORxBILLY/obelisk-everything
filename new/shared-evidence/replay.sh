#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test "$(realpath "$B")" = "$B"
test -x "$B"
export PYTHONDONTWRITEBYTECODE=1
python3 --version
node --version
lean --version
python3 -c 'import matplotlib,importlib.metadata as m;assert __debug__;print(matplotlib.__version__,m.version("playwright"))'
python3 pins.py
tmp=$(mktemp -d)
trap 'python3 -c "import sys,shutil;shutil.rmtree(sys.argv[1])" "$tmp"' EXIT
cp -r upstream *.py template.html Shared.lean "$tmp"
export LIB="$tmp/lib"
unzip -q upstream/mixed-original.zip -d "$tmp/upstream"
mkdir "$tmp"/{data,native,plates,lib}
unzip -q upstream/controller.zip -d "$LIB"
(
 cd "$tmp"
 lean Shared.lean
 python3 slices.py
 python3 orbit.py
) > "$tmp/first.log" &
p1=$!
(
 cd "$tmp"
 python3 bounds.py
) > "$tmp/bounds.log" &
p2=$!
(
 cd "$tmp"
 python3 certificate.py
) > "$tmp/trees.log" &
p3=$!
(
 cd "$tmp"
 python3 contacts.py
 python3 square.py
 python3 audit.py
 python3 paired.py
 python3 battery.py
 python3 installation.py
) > "$tmp/native.log" &
p4=$!
(
 cd "$tmp"
 for f in upstream/*-replay.js; do
    node "$f" >j.log
    cmp j.log "$(basename "$f" .js | sed 's|^|upstream/|').json"
    echo "Matched $f"
 done
) > "$tmp/joint.log" &
p5=$!
for j in "$p1" "$p2" "$p3" "$p4" "$p5";do wait "$j";done
cat "$tmp"/{first,bounds,trees,native,joint}.log
diff -qr data "$tmp/data"
diff -qr native "$tmp/native"
(cd "$tmp" && python3 render.py && python3 browser.py)
diff -qr plates "$tmp/plates"
cmp index.html "$tmp/index.html"
echo "All generated records, native specimens, atlas and plates match."

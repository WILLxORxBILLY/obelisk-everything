#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${LEAN36:?set absolute Lean 4.36.0 path}"
: "${NODE_PATH:?absolute node_modules path}"
t=$(mktemp -d)
export TMPDIR="$t"
echo "Scratch $t"
if test -f SHA256SUMS; then sha256sum --quiet -c SHA256SUMS;fi
(cd ..; python3 -I audit.py)
if [[ "${NATIVE:-1}" = 1 ]];then
    python3 -I native.py >"$t/native.log" 2>&1 &
    pid=$!
fi
"$LEAN36" -DwarningAsError=true Joint.lean | diff -u joint.log -
if grep -E 'sorryAx|error:' *.log;then exit 1;fi
if [[ -n "${GAP_RUN:-}" ]];then
    "$GAP_RUN" query.g >"$t/counts"
else
    gap -q -A -T -b query.g >"$t/counts"
fi
# Representative choices may vary even when all masses and dimensions agree.
grep -v '^class ' "$t/counts" > "$t/new"
grep -v '^class ' counts.txt | diff -u - "$t/new"
cp check.py make.py geometry.py Frame.obl "$t"
cp "$t/counts" "$t/counts.txt"
(cd "$t";python3 check.py) | diff -u results.txt -
python3 check.py | diff -u results.txt -
python3 probe.py | diff -u probe.txt -
python3 map.py | diff -u map.svg -
cp atlas.html "$t/old.html"
python3 bundle.py
cmp "$t/old.html" atlas.html
python3 browser.py "$t"
for s in gram curve steps growth gaps layers;do cmp "$t/$s.svg" "$s.svg";done
python3 cad.py "$t/check.step" | diff -u cad.txt -
for x in windows perfect; do
    g++ -std=c++17 -O3 -march=native "$x.cpp" -o "$t/$x"
done
"$t/windows" | diff -u windows.txt -
"$t/perfect" positive | diff -u positive.txt -
if [[ "${NATIVE:-1}" = 1 ]];then
    wait "$pid" || { tail "$t/native.log";exit 1; }
    tail -1 "$t/native.log"
fi
if [[ "${LARGE:-1}" = 1 ]];then
    "$t/perfect" | diff -u perfect.txt -
fi
if [[ "${INHERITED:-0}" = 1 ]];then
    g++ -std=c++17 -O3 -march=native ../22/twins.cpp -o "$t/twins"
    "$t/twins" | diff -u ../22/twins.txt -
    g++ -std=c++17 -O3 -march=native ../22/corr.cpp -o "$t/corr"
    "$t/corr" 129 30 66 | diff -u ../22/corr.txt -
fi
echo "Selected CP23 checks passed"

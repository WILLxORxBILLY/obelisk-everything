#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${LEAN36:?absolute path to Lean 4.36.0}"
: "${NODE_PATH:?installed Node dependencies}"
t=$(mktemp -d)
export TMPDIR="$t"
echo "Scratch $t"
(cd ..; python3 -I audit.py)
python3 -I native.py >"$t/native.log" 2>&1 &
pid=$!
for x in Seven Splice Instance Echo;do
    "$LEAN36" -DwarningAsError=true "$x.lean" | diff -u "${x,,}.log" -
done
if grep -E 'sorryAx|error:' *.log; then exit 1;fi
for pair in instance:Instance.lean stock:stock.json emit:Spin.obl short:short.txt signs:signs.json tour:tour.json prepare:scale.json map:map.svg;do
    python3 "${pair%:*}.py" | diff -u "${pair#*:}" -
done
python3 bundle.py
python3 browser.py "$t"
python3 cad.py "$t/Stock.step" | diff -u cad.txt -
for x in growth grid matrix strip echo joins;do cmp "$t/$x.svg" "$x.svg";done
git diff --exit-code --stat -- atlas.html path.json
g++ -O3 -std=c++17 -march=native control.cpp -o "$t/ctrl"
"$t/ctrl" | diff -u control.txt -
for x in local twins;do
    g++ -O3 -std=c++17 -march=native "$x.cpp" -o "$t/$x"
    "$t/$x" | diff -u "$x.txt" -
done
wait "$pid" || { tail -20 "$t/native.log";exit 1; }
tail -1 "$t/native.log"
python3 -I echo/native.py >"$t/echo.log" 2>&1 || { tail -20 "$t/echo.log";exit 1; }
tail -1 "$t/echo.log"
echo 'Native, Lean, production, signed frames, 3D and controls passed'
if [[ "${LARGE:-1}" == 1 ]];then
    g++ -O3 -std=c++17 -march=native corr.cpp -o "$t/corr"
    "$t/corr" 129 30 66 | diff -u corr.txt -
    g++ -O3 -std=c++17 -march=native perfect.cpp -o "$t/perfect"
    "$t/perfect" | diff -u perfect.txt -
fi
echo 'Checkpoint 22 passed'

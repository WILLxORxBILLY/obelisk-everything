#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${GENG:?path to nauty 2.8.9 geng}"
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-4}
t=$(mktemp -d)
for src in span residual frame recover; do
 g++ -std=c++17 -march=native -fopenmp -O3 "$src.cpp" -o "$t/$src"
done
for n in 7 8 9 10; do
 "$GENG" -cq "$n" | "$t/span" >"$t/m$n" 2>"$t/h$n"
 diff -u "hist$n.txt" "$t/h$n"
 echo "checked $n"
done
cat "$t"/m{7,8,9,10} | "$t/residual" | diff -u res.txt -
python3 base.py | diff -u base.txt -
python3 data.py | diff -u data.json -
i=0
for f in first second; do
 ((++i))
 s=$(sed -n "${i}p" winners.txt|cut -d' ' -f1)
 "$t/frame" "$s" 38 >"$t/$f"
 head -38 "$t/$f"|diff -u "$f.txt" -
 tail -1 "$t/$f"|"$t/recover" "$s" >>"$t/w"
 echo "checked $f parity search"
done
diff -u winners.txt "$t/w"
echo 'Exact search passed'

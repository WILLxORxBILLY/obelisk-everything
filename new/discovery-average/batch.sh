set -euo pipefail
g++ -std=c++17 -O3 -march=native batch.cpp -lgmpxx -lgmp -o "$OUT/batch"
cd "$OUT"
python3 -B - <<'PY' >witness.rows
import json
z=json.load(open('balances.json'))
for k in list(z['counts'])[1:]+['0']:
    print(*z['counts'][k],sum(i*n for i,n in enumerate(z['turns'][k])))
PY
./batch <input >finite 2>batch.log
gzip -n -9 -c suffix.trees >suffix.trees.gz
tail -5 batch.log

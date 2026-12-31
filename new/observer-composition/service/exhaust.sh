#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
g++ -O3 -march=native -std=c++20 -Wall -Werror exhaust.cpp -o "$tmp/exhaust"
python3 -B - <<'PY' | "$tmp/exhaust"
import json,hashlib
s=json.load(open('lower.json'))['Grouped']['summary']
assert hashlib.sha256(open('program.bin','rb').read()).hexdigest()==s['sha256']
print(s['width'],97+s['constants'],*[g[1] for g in s['groups']])
PY

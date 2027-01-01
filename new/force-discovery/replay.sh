#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
build=$(realpath "${1:?pass the build directory}")
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang" CORE="$build/finite" LEAN_PATH="$build"
OUT=$(mktemp -d)
export OUT
echo "Replay in $OUT"
python3 -V
lean -v
gcc -dumpfullversion
cmp "$build/Chain.lean" <(git show 0915b42525b9813d12ab2dc58effe1f08fc95a93:algorithm-20261223/checks/lean/Chain.lean)
cmp "$build/Chain.out" <(git show 0915b42525b9813d12ab2dc58effe1f08fc95a93:algorithm-20261223/checks/lean/Chain.log)
lean -o "$OUT/Exchange.olean" Exchange.lean | tee "$OUT/Exchange.log"
cmp evidence/Exchange.log "$OUT/Exchange.log"
python3 -B measure.py
python3 -B check.py "$OUT"
for f in evidence/*.{json,obl,bin}; do
  case "$f" in evidence/costs.json|evidence/benchmark.json) continue;; esac
  cmp "$f" "$OUT/${f##*/}"
done
echo 'All deterministic artefacts match.'

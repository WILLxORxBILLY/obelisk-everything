#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${OBL:?absolute path to obelisk-lang}" "${CORE:?absolute path to finite}"
export PYTHONPATH=.:../discovery-feedback:../discovery-37:../force-discovery:${PYTHONPATH:-} PYTHONDONTWRITEBYTECODE=1
export OUT=$(mktemp -d)
echo "$OUT"
sha256sum --quiet -c SHA256SUMS
OUT="$OUT/ports" python3 -B ../discovery-recursion/replay_port.py
cmp "$OUT/ports/port.json" ../discovery-recursion/state/port.json
src="$OUT/ports/LocalGeometry0.obl"
python3 -B ../discovery-37/roots.py "$src" |diff -u ../discovery-37/roots.log -
cmp "$OUT/routes.json" ../discovery-37/routes.json
python3 -B ../discovery-feedback/input.py "$src" >"$OUT/input"
bash free.sh
python3 -B audit.py "$src" "$OUT/free.json"|diff -u evidence/check.log -
bash horizon.sh
bash raw.sh "$src"
bash tails.sh
head -9 "$OUT/tails.log" |diff -u evidence/tails8.log -
bash synth.sh
for f in free.json free.log horizon.log raw.log tails.log trees.jsonl synth.log;do cmp "$OUT/$f" "evidence/$f";done
python3 -B plans.py "$src"|diff -u evidence/plans.log -
cmp "$OUT/runs.json" evidence/runs.json
bash rigid.sh "$src"
cmp "$OUT/rigid.log" evidence/rigid.log
echo 'All unrestricted bounds and four programs reproduced'
bash native.sh "$src"
diff -qr compiled "$OUT/compiled"
OUT="$OUT/selector" python3 -B choose.py
diff -qr selector "$OUT/selector"
lean Frontier.lean |diff -u evidence/lean.log -
sha256sum --quiet -c SHA256SUMS
echo 'All native controls, selector and Lean checks reproduced'

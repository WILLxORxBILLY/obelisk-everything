#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
t=$(mktemp -d "${TMPDIR:-/tmp}/gate39.XXXXXXXX")
trap 'rm -rf -- "$t"' EXIT
sha256sum *.json inputs/* price/*.json native/*.json native/*.obl shift/*.json atlas/Atlas.html > "$t/data"
if [[ "${1:-}" == --full ]];then sha256sum atlas/*.svg atlas/Plates.pdf Report.pdf >> "$t/data";fi
if [[ "${1:-}" != --compact ]];then
  bash ../experience/verify.sh >"$t/base.log"
  tail -1 "$t/base.log"
fi
(cd inputs;node entry.js|diff -u ../entry.json -;node nine.js |diff -u nine.json -;node history.js >"$t/hist";node restore.js >"$t/options")
python3 -I audit.py "$t/hist" |diff -u audit.log -
python3 -I restore.py "$t/options" |diff -u restore.log -
for n in access centre witness;do python3 -I "$n.py"|diff -u "$n.log" -;done
echo 'Trace, receiver, access and entropy certificates checked'
sh shift/verify.sh
if [[ "${1:-}" == --full ]];then
  bash native/verify.sh --full
  bash price/verify.sh --full
  bash lean/replay.sh |diff -u lean/lean.log -
  echo 'Lean 39 replayed'
  bash sources.sh|diff -u pins.txt -
  while read -r ref digest; do
    git show "$ref" |sha256sum |grep -q "^$digest "
  done <pins.txt
  for p in entry.js:eight-to-gate-replay-20270101.js nine.js:nine-role-gate-replay-20270101.js nine.json:nine-role-gate-results-20270101.json restore.js:joint-restore-pareto-20270101.js history.js:history-fibre-replay-20270101.js simultaneous-axis-replay.json all-seeds-shortest-replay.json;do
    f=${p%%:*}
    obj=$(grep -F ":new/joint-acquisition-frontier/${p##*:} " pins.txt|head -1|cut -d' ' -f1)
    git show "$obj"|cmp - "inputs/$f"
  done
  git show 7f329118:new/entropy-geometric-frontier-20261228/marked/packet.csv|cmp - ../marked/packet.csv
  echo 'All source pins and input copies matched'
  python3 -I figures.py
else
  bash price/verify.sh
  bash native/verify.sh
fi
python3 -I site.py
if [[ "${1:-}" == --full ]];then
  python3 -I browser.py|diff -u browser.log -
  python3 -B render.py
fi
sha256sum -c "$t/data"
echo 'Report 39 checks passed'

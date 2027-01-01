#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-}" in ''|--full|--compact);;*)exit 2;;esac
t=$(mktemp -d "${TMPDIR:-/tmp}/service40.XXXXXXXX")
trap 'rm -rf -- "$t"' EXIT
sha256sum *.json native/*.json native/*.obl clock/*.json monitor/*.json monitor/*.obl atlas/Atlas.html > "$t/data"
if [[ "${1:-}" == --full ]];then sha256sum atlas/*.svg atlas/Plates.pdf Report.pdf >> "$t/data";fi
if [[ "${1:-}" != --compact ]];then
  bash ../gate/verify.sh >"$t/base.log"
  tail -1 "$t/base.log"
fi
node peer.js|diff -u peer.json -
for n in hybrid receipt phase local fault orbit;do python3 -I "$n.py"|diff -u "$n.log" -;done
python3 -I monitor/test.py |diff -u monitor/offline.log -
echo 'Signed peer replay, panels, precision, feedback, diagnosis and mask 35 checked'
if [[ "${1:-}" == --full ]];then
  bash native/verify.sh --full
  python3 -I monitor/test.py --full|diff -u monitor/full.log -
  git show 9a652b98:new/joint-acquisition-frontier/forced-continuation-monitor-20270101.js|cmp - monitor/peer.js
  bash clock/verify.sh --full
  bash lean/replay.sh |diff -u lean/lean.log -
  echo 'Lean, 39 + 63 theorems, replayed'
  bash sources.sh|diff -u pins.txt -
  while read -r ref digest; do
    git show "$ref" |sha256sum |grep -q "^$digest "
  done <pins.txt
  git show 2f2a5a5c:new/joint-acquisition-frontier/original-eight-terminal-witness-replay-20270101.js |cmp - peer.js
  git show 0d69b63d:new/entropy-geometric-frontier-20261228/marked/packet.csv|cmp - ../marked/packet.csv
  echo 'Source pins and original input copies matched'
  python3 -I figures.py
else
  bash native/verify.sh
  bash clock/verify.sh
fi
python3 -I site.py
if [[ "${1:-}" == --full ]];then
  python3 -I browser.py|diff -u browser.log -
  python3 -B render.py
fi
sha256sum -c "$t/data"
echo 'Report 40 checks passed'

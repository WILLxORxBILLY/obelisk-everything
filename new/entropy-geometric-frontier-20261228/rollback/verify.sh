#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-}" in ''|--full|--compact);;*)exit 2;;esac
t=$(mktemp -d "${TMPDIR:-/tmp}/rollback41.XXXXXXXX")
trap 'rm -rf -- "$t"' EXIT
sha256sum *.json native/*.json native/*.obl growth/*.json atlas/Atlas.html > "$t/data"
if [[ "${1:-}" == --full ]];then sha256sum atlas/*.svg atlas/Plates.pdf Report.pdf >> "$t/data";fi
if [[ "${1:-}" != --compact ]];then
    bash ../service/verify.sh >"$t/base.log"
    tail -1 "$t/base.log"
fi
node peer.js |diff -u peer.log -
for n in frontier ledger bridge receipts;do python3 -I "$n.py"|diff -u "$n.log" -;done
echo 'Unlabelled peer, all cuts, 39 half-radius profiles, four simultaneous optima and Blueprint 24 plus all 512 receipt optima verified'
if [[ "${1:-}" == --full ]];then
  bash growth/verify.sh --full
  bash native/verify.sh --full
  bash lean/replay.sh|diff -u lean/lean.log -
  echo 'Lean, 39 + 33 reused and 42 new theorems checked'
  bash sources.sh|diff -u pins.txt -
  while read -r ref digest;do
    git show "$ref"|sha256sum|grep -q "^$digest "
  done <pins.txt
  git show 81b50c1b:new/joint-acquisition-frontier/UNLABELLED-ROLLBACK-20270101.md | python3 -c 'import sys; t=chr(96)*3; print(sys.stdin.read().split(t+"js\n")[1].split(t)[0].rstrip())' | cmp - peer.js
  git show 69b4a440:new/blueprint-transfer/controller.tsv|cmp - blueprint.tsv
  git show 86fd730e:new/entropy-geometric-frontier-20261228/marked/packet.csv |cmp - ../marked/packet.csv
  echo 'Verified source pins and exact copies'
  python3 -I figures.py
else
  bash growth/verify.sh
  bash native/verify.sh
fi
python3 -I site.py
if [[ "${1:-}" == --full ]];then
    python3 -I browser.py|diff -u browser.log -
    python3 -B render.py
fi
sha256sum -c "$t/data"
echo 'Report 41 checks passed'

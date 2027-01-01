#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-}" in ''|--compact|--full|--math);;*)exit 2;;esac
t=$(mktemp -d "${TMPDIR:-/tmp}/centre42.XXXXXXXX")
trap 'rm -rf -- "$t"' EXIT
sha256sum *.json native/archive.json native/fork.log grid.csv native/receipts/*.json native/*.obl > "$t/data"
if [[ "${1:-}" != --math ]];then sha256sum atlas/Atlas.html >> "$t/data";fi
if [[ "${1:-}" == --full ]];then sha256sum atlas/*.svg atlas/Plates.pdf Report.pdf >> "$t/data";fi
if [[ "${1:-}" != --compact ]];then
  bash ../rollback/verify.sh >"$t/base"
  tail -1 "$t/base"
fi
for n in law construct waits;do python3 -I "$n.py"|diff -u "$n.log" -;done
python3 -I native/generate.py
if [[ "${1:-}" == --full || "${1:-}" == --math ]];then
   bash sources.sh|diff -u pins.txt -
   while read -r ref digest;do git show "$ref"|sha256sum|grep -q "^$digest ";done <pins.txt
   git show bc825ccf:new/entropy-geometric-frontier-20261228/marked/packet.csv |cmp - ../marked/packet.csv
   python3 -I native/archive.py|diff -u native/archive.log -
   bash lean/replay.sh |diff -u lean/lean.log -
   echo 'Verified pins and all 46 Lean statements'
   bash hinge/verify.sh --full
   bash e6/verify.sh --full
   if [[ "$1" == --full ]];then
      python3 -I native/replay.py --full |diff -u native/replay.log -
      python3 -I figures.py
   else python3 -I native/replay.py |diff -u native/replay.log -;fi
else
   python3 -I native/replay.py |diff -u native/replay.log -
   bash hinge/verify.sh
   bash e6/verify.sh
fi
if [[ "${1:-}" != --math ]];then python3 -I site.py;fi
if [[ "${1:-}" == --full ]];then
  python3 -I browser.py|diff -u browser.log -
  python3 -B render.py
fi
sha256sum -c "$t/data"
echo "Report 42 checks passed ${1:-offline}"

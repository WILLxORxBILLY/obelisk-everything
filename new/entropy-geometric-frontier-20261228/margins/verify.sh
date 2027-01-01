#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-}" in ''|--compact|--full|--math);;*)exit 2;;esac
t=$(mktemp -d "${TMPDIR:-/tmp}/margins45.XXXXXXXX")
trap 'rm -rf -- "$t"' EXIT
sha256sum *.json *.obl native/*.json native/*.obl order/*.json moves.csv >"$t/data"
if [[ "${1:-}" != --math ]];then sha256sum atlas/Atlas.html >>"$t/data";fi
if [[ "${1:-}" == --full ]];then sha256sum atlas/*.svg atlas/Plates.pdf Report.pdf >>"$t/data";fi
if [[ "${1:-}" != --compact ]];then
   bash ../cycles/verify.sh >"$t/previous"
   tail -1 "$t/previous"
fi
extra=()
if [[ "${1:-}" == --full || "${1:-}" == --math ]];then
   bash sources.sh|diff -u pins.txt -
   while read -r ref digest;do git show "$ref"|sha256sum|grep -q "^$digest ";done <pins.txt
   git show f8081d42:new/entropy-geometric-frontier-20261228/marked/packet.csv|cmp - ../marked/packet.csv
   git show 08106705:new/joint-acquisition-frontier/native-quota-span.cjs >"$t/span.cjs"
   git show f7c6fc19:new/fork-beal/after/controller22/rows.json >"$t/rows.json"
   node "$t/span.cjs" "$t/rows.json"|diff -u span.log -
   python3 -I quota.py <"$t/rows.json"|diff -u quota.log -
   bash lean/replay.sh |diff -u lean/lean.log -
   echo 'Verified pins, 51 Lean statements and inherited dependencies'
   g++ -O3 -std=c++17 enumerate.cpp -o "$t/enum"
   "$t/enum"|diff -u tours.log -
   echo 'All 67108864 context tours confirmed'
   extra=(--full)
fi
bash native/verify.sh "${extra[@]}"
bash order/verify.sh
for n in attachment codes panel menus spectra;do python3 -I "$n.py"|diff -u "$n.log" -;done
python3 -I judge.py "${extra[@]}" |diff -u judge.log -
if [[ "${1:-}" == --full ]];then python3 -I figures.py;fi
if [[ "${1:-}" != --math ]];then python3 -I site.py;fi
if [[ "${1:-}" == --full ]];then
   python3 -I browser.py|diff -u browser.log -
   python3 -B render.py
fi
sha256sum -c "$t/data"
echo "Report 45 checks passed ${1:-offline}"

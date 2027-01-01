#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-}" in ''|--compact|--full|--math);;*)exit 2;;esac
t=$(mktemp -d "${TMPDIR:-/tmp}/cycles44.XXXXXXXX")
trap 'rm -rf -- "$t"' EXIT
sha256sum *.json *.obl native/*.json native/*.obl macros/*.json >"$t/data"
if [[ "${1:-}" != --math ]];then sha256sum atlas/Atlas.html >>"$t/data";fi
if [[ "${1:-}" == --full ]];then sha256sum atlas/*.svg atlas/Plates.pdf Report.pdf >>"$t/data";fi
if [[ "${1:-}" != --compact ]];then
   bash ../fibres/verify.sh >"$t/previous"
   tail -1 "$t/previous"
fi
extra=()
if [[ "${1:-}" == --full || "${1:-}" == --math ]];then
   bash sources.sh|diff -u pins.txt -
   while read -r ref digest;do git show "$ref"|sha256sum|grep -q "^$digest ";done <pins.txt
   git show 032fcf1f:new/entropy-geometric-frontier-20261228/marked/packet.csv|cmp - ../marked/packet.csv
   bash lean/replay.sh |diff -u lean/lean.log -
   echo 'Verified pins, 50 Lean statements and inherited dependencies'
   extra=(--full)
fi
bash macros/verify.sh "${extra[@]}"
bash native/verify.sh "${extra[@]}"
for n in tape height bounds gauge horizon flow;do python3 -I "$n.py"|diff -u "$n.log" -;done
python3 -I judge.py "${extra[@]}" |diff -u judge.log -
python3 -I judge.py --gauge "${extra[@]}" |diff -u gauge-judge.log -
if [[ "${1:-}" == --full ]];then python3 -I figures.py;fi
if [[ "${1:-}" != --math ]];then python3 -I site.py;fi
if [[ "${1:-}" == --full ]];then
   python3 -I browser.py|diff -u browser.log -
   python3 -B render.py
fi
sha256sum -c "$t/data"
echo "Report 44 checks passed ${1:-offline}"

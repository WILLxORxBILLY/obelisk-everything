#!/usr/bin/env bash
set -euo pipefail
: "${B:?set B to the absolute path of obelisk-lang}"
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
L="${LEAN415:-lean}"
"$L" --version | grep 'version 4.15.0'
python3 --version
tmp=$(mktemp -d)
trap 'rm -f "$tmp/result";rmdir "$tmp"' EXIT
check(){
  local name=$1
  shift
  "$@" | tee "$tmp/result"
  diff -u "$name.txt" "$tmp/result"
}
check pent-lean "$L" -DwarningAsError=true Pentagon.lean
check marker-lean "$L" -DwarningAsError=true Marker.lean
check rounds-lean "$L" -DwarningAsError=true Rounds.lean
if grep -E 'sorryAx|declaration uses .*sorry' *-lean.txt;then exit 1;fi
check pentagon python3 pentagon.py
check readout python3 readout.py
check pent-reverse python3 ../native.py Pentagon*.obl
check optimum python3 optimum.py
check relay python3 relay.py
check native-relay python3 native_relay.py
check relay-reverse python3 ../native.py Relay*.obl
for k in localrounds alphabet unions obstruction;do check "$k" python3 "$k.py";done
check native-local python3 native_local.py
check local-reverse python3 ../native.py Local*.obl
python3 render.py
sha256sum --check artifacts.sha256
if [[ "${1:-}" == --visual ]];then check visual python3 visual.py;fi
echo 'Reports 95–97 replayed'

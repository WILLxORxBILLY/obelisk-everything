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
for file in Role Choice;do
  check "${file,,}-lean" "$L" -DwarningAsError=true "$file.lean"
done
if grep -E 'sorryAx|declaration uses .*sorry' *-lean.txt;then exit 1;fi
for k in role charge orbit fork polling anonymous untyped fibres returns restore fixtures service silent;do
  check "$k" python3 "$k.py"
done
check nine python3 native_all.py
check charge-reverse python3 ../native.py Charge*.obl
check service-reverse python3 ../native.py Ring*.obl Fork*.obl
check nine-reverse python3 ../native.py Nine*.obl
check silent-reverse python3 ../native.py Silent*.obl
python3 render.py
sha256sum --check artifacts.sha256
if [[ "${1:-}" == --visual ]];then check visual python3 visual.py;fi
echo 'Reports 92–94 replayed'

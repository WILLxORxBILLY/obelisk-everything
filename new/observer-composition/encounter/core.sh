#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${B:?Set B to the absolute path of obelisk-lang}"
test -x "$B"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
while IFS=$'\t' read -r f sha rev path; do
  copy(){ if [[ "$f" == *.gz ]];then gzip -dc "$f";else cat "$f";fi; }
  test "$(copy |sha256sum | cut -d' ' -f1)" = "$sha"
  if [[ "${CHECK_REFS:-0}" == 1 ]];then git show "$rev:$path"|cmp - <(copy);fi
done <pins.tsv
echo 'Pinned sources verified.'
check(){ local src=$1;shift; "$@"|cmp - "$src"; echo "$src verified"; }
(cd formal; check verify.log bash verify.sh)
(cd blind; check checks.log python3 -B verify.py)
(cd taps; check checks.log python3 -B check.py)
for a in check lower aperture certificates edge edge_lower matched;do check "evidence/$a.log" python3 -B "$a.py";done
check evidence/native.log python3 -B emit.py
check evidence/edge_native.log python3 -B edge_native.py
echo 'All structured data and 45 native programs verified.'

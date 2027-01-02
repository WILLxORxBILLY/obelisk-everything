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
(cd formal;check verify.log bash verify.sh;check checks.log python3 -B check.py)
check evidence/alternatives.log python3 -B alternatives.py
(cd repair;check checks.log python3 -B check.py)
for n in metric group dist;do check evidence/$n.log python3 -B "$n.py";done
(cd inplace;check live.log bash live.sh)
check evidence/native.log python3 -B native52.py
echo 'Group premises, distance bounds, closed quotients, 12 tape executions and 30 native programs verified.'

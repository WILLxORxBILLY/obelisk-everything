#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${B:?Set B to the absolute path of obelisk-lang}"
test -x "$B"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
while IFS=$'\t' read -r f sha rev path; do
  copy(){ if [[ "$f" == *.md.gz ]];then gzip -dc "$f";else cat "$f";fi; }
  test "$(copy |sha256sum | cut -d' ' -f1)" = "$sha"
  if [[ "${CHECK_REFS:-0}" == 1 ]];then git show "$rev:$path"|cmp - <(copy);fi
done <pins.tsv
echo 'Pinned sources verified.'
check(){ local src=$1;shift; "$@"|cmp - "$src"; echo "$src verified"; }
lean --version
python3 --version
g++ --version |head -1
for t in formal/Endure formal/Relay orbit/Unordered; do
  if grep -Eq 'sorry|admit|native_decide|^axiom |^unsafe |implemented_by' "$t.lean";then exit 1;fi
done
check formal/endure.log lean -j2 -DwarningAsError=true formal/Endure.lean
check formal/relay.log lean -j2 -DwarningAsError=true formal/Relay.lean
check evidence/relay.log python3 -B relay.py
check orbit/lean.log lean -j2 -DwarningAsError=true orbit/Unordered.lean
test "$(cat formal/endure.log formal/relay.log orbit/lean.log|grep -c "^'")" = 23
d=$(mktemp -d)
for f in all solve;do g++ -std=c++17 -O3 -Wall -Wextra -Werror "$f.cpp" -o "$d/$f";done
"$d/all"|check evidence/all.log python3 -B complete.py
cat words.txt active.txt|check evidence/matrices.log "$d/solve" verify
check evidence/rigid.log python3 -B rigid.py
check evidence/tour.log python3 -B tour.py
check evidence/silence.log python3 -B silence.py
(cd local;check checks.log python3 -B check.py)
(cd orbit;check checks.log python3 -B check.py)
check evidence/native.log python3 -B native54.py
echo '23 Lean declarations, 268435456 charts, 4 rigidity witnesses, 27 native programs, 2650 verdicts and 258 reversals verified.'

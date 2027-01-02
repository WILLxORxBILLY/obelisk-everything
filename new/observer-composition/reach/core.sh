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
lean --version
python3 --version
g++ --version |head -1
python3 -B formal/generate.py
check evidence/triples.log python3 -B triple.py
check evidence/opening.log python3 -B opening.py
check evidence/shortest.log python3 -B shortest.py
check formal/triple.log lean -j2 -DwarningAsError=true formal/Triple.lean
for t in formal/Triple formal/Exact formal/Memory distance/Distance;do
  ! grep -Eq 'sorry|admit|native_decide|^axiom |^unsafe |implemented_by' "$t.lean" || exit 1
done
check formal/memory.log lean -j2 -DwarningAsError=true formal/Memory.lean
check formal/exact.log lean -j2 -DwarningAsError=true formal/Exact.lean
check distance/lean.log lean -j2 -DwarningAsError=true distance/Distance.lean
test "$(cat formal/*.log distance/lean.log|grep -c "^'")" = 50
! grep -Eq 'sorryAx|ofReduceBool|ofReduceNat|_native|trustCompiler' formal/*.log distance/lean.log || exit 1
check distance/checks.log python3 -B distance/check.py
check catalogue/checks.log python3 -B catalogue/catalogue.py
check evidence/history.log python3 -B catalogue/catalogue.py --history
check persistence/checks.log python3 -B persistence/check.py
d=$(mktemp -d)
export DET="$d/det"
g++ -std=c++17 -O3 -Wall -Wextra -Werror det.cpp -o "$DET"
check evidence/forest.log python3 -B forest.py
check evidence/search.log python3 -B search.py
check evidence/bare.log python3 -B raw.py
check evidence/route.log python3 -B route.py
check evidence/native.log python3 -B plant.py
echo '50 Lean declarations, maximal domains, 1,424 shortest words, 79 native programs and 614 reversals verified.'

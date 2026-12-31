#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
export LC_ALL=C
d=$(mktemp -d)
while IFS=$'\t' read -r file sha commit path;do
    printf '%s  %s\n' "$sha" "$file" | sha256sum --quiet -c -
    if [[ "${CHECK_REFS:-0}" == 1 ]]; then git show "$commit:$path" | cmp - "$file"; fi
done < pins.tsv
echo "Graph and multiple questions, four source pins verified."
# Extract SwitchSAT and Realize. Adapt list-membership elaboration to Lean 4.36.
sed -n '6p;12735,13403p;/^#print axioms ObeliskChain.Realize/p' peer/Chain.lean |
    sed -E 's/\(List.mem_cons_self ([a-zA-Z]) ([a-zA-Z_]+)\)/(@List.mem_cons_self _ \1 \2)/g;30s/decide/simp [allF]; decide/' > "$d/Graph.lean"
cp peer/ManyQuestions.lean Receiver.lean "$d/"
python3 -B peer/realize_check.py | tee "$d/graph.log"
cmp peer/realize_check.log "$d/graph.log"
python3 -B audit.py
cd "$d"
if grep -nE 'sorry|^axiom |native_decide|implemented_by' *.lean; then exit 1; fi
export LEAN_PATH="$PWD"
lean -j2 -o Graph.olean Graph.lean > Graph.log 2>&1 || { cat Graph.log; exit 1; }
lean -j2 -DwarningAsError=true -o ManyQuestions.olean ManyQuestions.lean > ManyQuestions.log 2>&1 || { cat ManyQuestions.log; exit 1; }
lean -j2 -DwarningAsError=true Receiver.lean > Receiver.log 2>&1 || { cat Receiver.log; exit 1; }
grep -hE 'depends on axioms|does not depend on any axioms' Graph.log ManyQuestions.log Receiver.log > dependencies
cat dependencies
test "$(wc -l < dependencies)" -eq 27
if grep -E 'sorryAx|_native|implemented_by' dependencies; then exit 1; fi

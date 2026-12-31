#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE DRY
export PYTHONDONTWRITEBYTECODE=1
test -x "$B"
d=$(mktemp -d)
while IFS=$'\t' read -r file sha commit path;do
    printf '%s  %s\n' "$sha" "$file" | sha256sum --quiet -c -
    if [[ "${CHECK_REFS:-0}" == 1 ]]; then git show "$commit:$path" | cmp - "$file"; fi
done < pins.tsv
echo 'All witness source pins verified.'
lean --version
python3 -B experiment.py
python3 -B processor.py > "$d/proc" 2>&1 & proc=$!
bash graph/verify.sh > "$d/graph" 2>&1 & graph=$!
python3 -I -B peer/packet.py | cmp peer/six.json -
lean -j2 -DwarningAsError=true Typed.lean | tee "$d/core"
test "$(grep -c '^.Typed\.' "$d/core")" -eq 6
if grep -Eq 'sorryAx|_native' "$d/core"; then exit 1; fi
lean -j2 peer/PairFold.lean
bash fold/verify.sh
bash charge/verify.sh
python3 -B twins.py
python3 -B prefix.py
wait "$graph" || { cat "$d/graph"; exit 1; }
cat "$d/graph"
wait "$proc" || { cat "$d/proc"; exit 1; }
cat "$d/proc"
python3 -B symbolic.py
python3 -B exchange.py
python3 -B render.py
echo 'Observer 38 replay passed.'

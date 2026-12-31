#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
test -x "$B"
d=$(mktemp -d)
while IFS=$'\t' read -r file sha commit path;do
  printf '%s  %s\n' "$sha" "$file" | sha256sum --quiet -c -
  if [[ "${CHECK_REFS:-0}" == 1 ]]; then git show "$commit:$path" | cmp - "$file"; fi
done < pins.tsv
echo 'Grounding peer pins verified.'
lean --version
python3 -B mass.py
python3 -B live.py >"$d/live" 2>&1 & live=$!
bash splice/verify.sh >"$d/splice" 2>&1 & splice=$!
(
    python3 -B compare.py
    (cd peer && python3 -B feedback.py)
    mkdir -p "$d/native"
    cp peer/{device,feedback16}.py "$d/"
    PYTHONPATH="$PWD/../witness/peer" python3 -B "$d/feedback16.py" "$B" --record > "$d/16"
    cmp peer/feedback16.jsonl "$d/16"
    echo 'All eight Blueprint 16 controls, reversed native runs, ledgers and hashes match.'
) > "$d/up" 2>&1 & up=$!
lean -j2 -DwarningAsError=true Service.lean | tee "$d/lean"
test "$(grep -c '^.Ground\.' "$d/lean")" -eq 7
if grep -Eq 'sorryAx|_native|implemented_by' "$d/lean" Service.lean;then exit 1;fi
bash kernel/verify.sh
bash aperture/verify.sh
g++ -std=c++17 -Wall -Wextra -Werror -O3 motion.cpp -o "$d/motion"
"$d/motion" > "$d/motion.tsv"
cmp motion.tsv "$d/motion.tsv"
python3 -B policy.py
python3 -B moving.py
python3 -B contacts.py
for job in live splice up;do
    wait "${!job}" || { tail -14 "$d/$job";exit 1; }
    cat "$d/$job"
done
python3 -B render.py
echo 'Observer 39 verified.'

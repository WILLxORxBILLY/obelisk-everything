#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
test -x "$B"
d=$(mktemp -d)
while IFS=$'\t' read -r file sha commit path;do
 printf '%s  %s\n' "$sha" "$file"|sha256sum --quiet -c -
 if [[ "${CHECK_REFS:-0}" == 1 ]];then git show "$commit:$path"|cmp - "$file";fi
done <pins.tsv
echo 'Pinned inputs verified.'
g++ -std=c++20 -O3 orient.cpp -o "$d/ori"
"$d/ori" |cmp - orientation.txt
python3 -B joint.py
python3 -B chronicle.py
python3 -B coupling.py
lean -j2 -DwarningAsError=true Service.lean|tee "$d/lean"
test "$(grep -c "^'Common[.]" "$d/lean")" = 16
if grep -Eq 'sorryAx|_native|implemented_by' "$d/lean";then exit 1;fi
for x in boundary access packet;do bash "$x"/verify.sh;done
python3 -B native42.py
python3 -B replay_body.py
python3 -B render.py
echo "Observer 42 replay complete."

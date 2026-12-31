#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
test -x "$B"
d=$(mktemp -d)
for loc in . ../resident;do (
    cd "$loc"
    while IFS=$'\t' read -r file sha commit path;do
        printf '%s  %s\n' "$sha" "$file" | sha256sum --quiet -c -
        if [[ "${CHECK_REFS:-0}" == 1 ]]; then git show "$commit:$path" | cmp - "$file";fi
    done <pins.tsv
);done
for stem in reuse- quadratic- certification-;do
    node "../resident/peer/${stem}check.mjs" |cmp - "../resident/peer/${stem}checks.json"
done
echo 'Pinned sources, reuse, discovery and certification scripts verified.'
lean --version
for j in receiver detect learned;do
    bash "$j/verify.sh" >"$d/$j" 2>&1 &
    printf -v "$j" '%s' "$!"
done
python3 -B price.py
lean -j2 -DwarningAsError=true Receiver.lean|tee "$d/lean"
test "$(grep -c "^'Lifted\\." "$d/lean")" = 8
if grep -Eq 'sorryAx|implemented_by|_native' "$d/lean" Receiver.lean;then exit 1;fi
for j in detect learned receiver;do
    wait "${!j}" || { tail -15 "$d/$j";exit 1; }
    cat "$d/$j"
done
python3 -B render.py
echo 'Observer 41 verified.'

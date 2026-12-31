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
echo '29 pinned sources and results match.'
for stem in '' reuse- quadratic- certification-;do
    file=peer/${stem}check.mjs
    [[ -n "$stem" ]] || file=peer/verify.mjs
    node "$file" |cmp - "peer/${stem}checks.json"
done
echo 'All four joint-acquisition finite scripts match their published answers.'
python3 -B peer/joint.py
lean --version
bash scalar/verify.sh >"$d/s" 2>&1 & s=$!
bash native/verify.sh >"$d/n" 2>&1 & n=$!
bash sector/verify.sh >"$d/c" 2>&1 & c=$!
python3 -B price.py
python3 -B write.py
lean -j2 -DwarningAsError=true Binding.lean |tee "$d/bind"
lean -j2 -o "$d/Split.olean" scalar/Split.lean >/dev/null
LEAN_PATH="$d" lean -j2 -DwarningAsError=true Patch.lean |tee "$d/patch"
test "$(cat "$d/bind" "$d/patch"|grep -Ec "^'(Patch|Bind)\.")" = 10
if grep -Eq 'sorryAx|implemented_by|_native' "$d/bind" "$d/patch" Binding.lean Patch.lean;then exit 1;fi
for j in s n c;do
    wait "${!j}" || { tail -15 "$d/$j";exit 1; }
    cat "$d/$j"
done
python3 -B obstructions.py
python3 -B render.py
echo 'Observer 40 verified.'

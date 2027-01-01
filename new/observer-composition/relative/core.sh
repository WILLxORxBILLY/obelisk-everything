#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${B:?Set the pinned obelisk-lang executable}"
test -x "$B"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
d=$(mktemp -d)
while IFS=$'\t' read -r file sha commit path;do
 printf '%s  %s\n' "$sha" "$file"|sha256sum --quiet -c -
 if [[ "${CHECK_REFS:-0}" == 1 ]];then git show "$commit:$path"|cmp - "$file";fi
done <pins.tsv
echo 'Source digests verified.'
python3 --version
python3 -c 'import sympy;print("SymPy",sympy.__version__)'
echo "Evaluator $(sha256sum "$B"|cut -c1-64)"
for folder in audit native formal; do
  bash "$folder"/verify.sh >"$d/$folder"
  cmp "$d/$folder" "evidence/$folder.log"
  cat "$d/$folder"
done
for study in seam bypass seek proof routing anon feedback walk experiment tour drift complete;do
 echo "$study"
 python3 -B "$study.py"
done
echo 'Report 47 native, Lean and exact experiment checks passed.'

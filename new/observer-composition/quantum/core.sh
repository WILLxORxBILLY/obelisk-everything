#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
test -x "$B"
snap=$(sha256sum certificate.json roster.json native/evidence.json)
d=$(mktemp -d)
while IFS=$'\t' read -r file sha commit path;do
 printf '%s  %s\n' "$sha" "$file"|sha256sum --quiet -c -
 if [[ "${CHECK_REFS:-0}" == 1 ]];then git show "$commit:$path"|cmp - "$file";fi
done <pins.tsv
echo 'Pinned inputs verified.'
python3 --version
python3 -c 'import sympy;print("SymPy",sympy.__version__)'
echo "Interpreter $(sha256sum "$B" | cut -c1-64)"
python3 -B Boundary.py
python3 -B roster.py
bash formal/verify.sh
if [[ "${CHECK_REFS:-0}" == 1 ]];then python3 -B descent/audit.py --git; else python3 -B descent/audit.py;fi >"$d"/audit
lean -j2 -DwarningAsError=true descent/Envelope.lean >>"$d"/audit
cmp "$d"/audit descent/audit.log
cat "$d"/audit
bash native/verify.sh
python3 -I peer/obl_eval2.py native|tee "$d"/second
grep -q 'TOTAL evaluated 144, hold 144, do not hold 0, skipped 0' "$d"/second
sha256sum --check --quiet <<<"$snap"
echo 'Observer 46 proof and native checks complete.'

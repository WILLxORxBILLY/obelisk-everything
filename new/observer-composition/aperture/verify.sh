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
snap=$(sha256sum feedback.json full.json routing.json results.json trit.json native/traces.json index.html)
python3 --version
rustc --version
echo "Interpreter $(sha256sum "$B" | cut -c1-64)"
bash formal/verify.sh
lean -j2 -DwarningAsError=true formal/Mixer.lean | tee "$d"/lean
test "$(grep -c "^'CleanMixer" "$d"/lean)" = 6
if grep -Eq 'sorryAx|_native|implemented_by|ofReduceBool|trustCompiler' "$d"/lean;then exit 1;fi
python3 -B bridge.py
python3 -B trit.py
python3 -B routing.py
python3 -B feedback.py
bash native/verify.sh
python3 -B cad/verify.py
bash cad/rebuild.sh "$d/solids" --solids-only
python3 -B build.py
sha256sum --check --quiet <<<"$snap"
FIGDIR="$d" python3 -B render.py
python3 -B -c 'from pypdf import PdfReader; assert len(PdfReader("evidence/plates.pdf").pages)==13'
echo 'Report 45 replay complete.'

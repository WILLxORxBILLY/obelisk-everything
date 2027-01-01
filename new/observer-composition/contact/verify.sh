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
snap=$(sha256sum marker.json pulses.json gate.json audit.json native/{reject,bills}.json calibration/results.json stock/data.json)
python3 --version
rustc --version
echo "Interpreter $(sha256sum "$B" | cut -c1-64)"
bash formal/verify.sh
for job in coherent.py many.py variants.py audit.py pulses.py marker.py;do python3 -B "$job";done
for dir in stock native calibration;do bash "$dir"/verify.sh;done
sha256sum --check --quiet <<<"$snap"
python3 -B render.py

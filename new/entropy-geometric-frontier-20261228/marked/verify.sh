#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tests=$(mktemp -d "${TMPDIR:-/tmp}/marked.XXXXXXXX")
trap 'rm -rf -- "$tests"' EXIT
sha256sum atlas/Atlas.html *.json *.csv > "$tests/data"
if [[ "${1:-}" == --full ]];then sha256sum atlas/*.svg atlas/Plates.pdf Report.pdf >> "$tests/data";fi
bash ../late/verify.sh > "$tests/base.log"
tail -1 "$tests/base.log"
for task in pullback horizon descent;do
  python3 -I "$task.py" | diff -u "$task.log" -
  echo "$task passed"
done
python3 -I colour.py |diff -u colour.log -
bash native/verify.sh "$@"
python3 -I site.py
if [[ "${1:-}" == --full ]]; then
  : "${WORKDIR:?set WORKDIR to native scratch}" "${MATHLIB:?set MATHLIB to prepared Mathlib checkout}"
  python3 -I -B run_colour.py "$WORKDIR/verified" |diff -u colour-check.log -
  lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/Conserved.lean |diff -u lean/conserved.log -
  echo "Conserved sign, nonlinear native code and nine reversals passed"
  bash lean/replay.sh | diff -u lean/lean.log -
  echo 'Lean character and loss identities checked'
  while read -r ref digest;do
    git show "$ref" | sha256sum | grep -q "^$digest "
  done <pins.txt
  echo 'All historical source digests matched'
  for pin in f9c9f4c9660e6f4a0f8070bf0912248d160d4856:marked-geometry 2bbb6a3ee4647e70c859414db352a831e4e39982:transport-entropy;do
    peer=${pin%:*}:new/joint-acquisition-frontier/${pin#*:}
    git show "$peer-check.mjs" > "$tests/peer.mjs"
    git show "$peer-checks.json" > "$tests/peer.json"
    node "$tests/peer.mjs" |diff -u "$tests/peer.json" -
    echo "$peer matched"
  done
  TMPDIR="$tests" python3 -I -B fault.py "$WORKDIR/verified" | diff -u fault.log -
  echo 'All 256 pure-status controls and reversed assertions passed'
  python3 -I figures.py
  python3 -I site.py
  python3 -I browser.py |diff -u browser.log -
  python3 -B render.py
fi
sha256sum -c "$tests/data"
echo 'Report 36 checks passed'

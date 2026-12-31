#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
test -x "$B"
python3 --version
python3 -c 'import matplotlib,numpy; assert __debug__; print("Matplotlib",matplotlib.__version__,"numpy",numpy.__version__)'
tmp=$(mktemp -d)
trap 'python3 -c "import shutil,sys;shutil.rmtree(sys.argv[1])" "$tmp"' EXIT
lean --version
(
  set -e
  lean -o "$tmp/Operational.olean" Operational.lean > "$tmp/parent.txt"
  LEAN_PATH="$tmp" lean Binding.lean > "$tmp/axioms.txt"
) &
proof=$!
python3 -u experiment.py "$B"
cp -r source *.py template.html "$tmp/"
mkdir "$tmp/data"
(
  cd "$tmp"
  python3 -u audit.py
  python3 -u sweep.py
)
wait "$proof"
diff -u data/parent.txt "$tmp/parent.txt"
diff -u data/axioms.txt "$tmp/axioms.txt"
cat "$tmp/parent.txt" "$tmp/axioms.txt"
cp data/trials.json "$tmp/data"
cp "$tmp"/{parent,axioms}.txt "$tmp/data"
(cd "$tmp" && python3 plates.py)
diff -qr data "$tmp/data"
diff -qr plates "$tmp/plates"
cmp index.html "$tmp/index.html"
echo "All experimental records, audit tables, plots and HTML reproduced"
if [[ ${CHECK_UI:-1} == 1 ]]; then python3 browser_check.py; fi
echo "Replay complete"

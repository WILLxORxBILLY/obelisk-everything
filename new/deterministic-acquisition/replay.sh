#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${B:?Set B to the absolute path to the pinned obelisk-lang executable}"
test -x "$B"
export PYTHONDONTWRITEBYTECODE=1
tmp=$(mktemp -d)
trap 'python3 -c "import sys,shutil;shutil.rmtree(sys.argv[1])" "$tmp"' EXIT
python3 --version
python3 -c 'import numpy,matplotlib,importlib.metadata as m;assert __debug__;print(numpy.__version__,matplotlib.__version__,m.version("playwright"))'
lean --version
cp -r source native *.py template.html "$tmp/"
mkdir "$tmp/data" "$tmp/plates"
(
 lean Cost.lean
 lean Grid.lean
) > "$tmp/lean.log" &
leanjob=$!
(
 cd "$tmp"
 python3 finite.py
 python3 certify.py
) > "$tmp/trees.log" &
treejob=$!
(
 cd "$tmp"
 python3 trials.py
 python3 paired.py
 python3 bounded.py
) > "$tmp/trials.log" &
trialsjob=$!
(
 cd "$tmp"
 python3 drift.py
) > "$tmp/moving.log"
wait "$leanjob"
wait "$treejob"
(
 cd "$tmp"
 python3 transport.py
) > "$tmp/transport.log"
wait "$trialsjob"
if grep -E 'sorryAx|error:' "$tmp/lean.log";then exit 1;fi
cat "$tmp"/{lean,trees,trials,moving,transport}.log
(
 cd "$tmp"
 python3 render.py
 python3 browser.py
)
diff -qr data "$tmp/data"
diff -qr native "$tmp/native"
diff -qr plates "$tmp/plates"
cmp index.html "$tmp/index.html"
echo 'All native files, decisions, receipts, plots and offline viewer reproduced'
echo 'Replay complete'

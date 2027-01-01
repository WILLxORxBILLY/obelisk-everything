#!/usr/bin/env bash
# Supply the absolute directory created by ../force-discovery/build.sh.
set -euo pipefail
cd "$(dirname "$0")"
build=$(realpath "${1:?supply build directory}")
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang" CORE="$build/finite"
export PYTHONPATH=../discovery-speed:../discovery-compact
tmp=$(mktemp -d)
echo "Extra verification in $tmp"
sha256sum --quiet -c SHA256SUMS
python3 -B replay.py "$build" "${@:2}"
python3 -B blocks.py horizon "$tmp/blocks.json"
OUT="$tmp/guards" python3 -B guards.py
diff -qr guards "$tmp/guards"
lean Guard.lean | diff -u Guard.log -
for pair in 'late release' 'lanes exploratory' 'compare speed'; do
  read -r f sub <<< "$pair"
  OUT="$tmp/$sub" python3 -B "$f.py" finals
  for header in "$sub"/*.h; do cmp "$header" "$tmp/$header"; done
done
python3 -B - "$tmp" <<'PY'
from pathlib import Path
import sys,json
for f in ['speed/results.json','release/cpu.json','exploratory/cpu.json','blocks.json']:
    d,e=[json.loads((Path(p)/f).read_text()) for p in ['.',sys.argv[1]]]
    assert d['checks']==e['checks']
    if 'compiles' in e:
        assert [a['source'] for a in d['compiles']]==[a['source'] for a in e['compiles']]
PY
python3 -B figure.py
python3 -B mask_plot.py
sha256sum --quiet -c SHA256SUMS
echo 'Replay complete'

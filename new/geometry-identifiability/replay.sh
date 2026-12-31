#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
FULL=${FULL:-0}
CHECK_PLATES=${CHECK_PLATES:-1}
CHECK_UI=${CHECK_UI:-1}
: "${B:?Set B to the absolute path to obelisk-lang}"
python3 --version
python3 -c "import numpy as np; assert __debug__; print('NumPy',np.__version__)"
python3 native_gen.py
python3 native_check.py "$B"
lean --version
log=$(lean Geometry.lean)
echo "$log"
[[ $(grep -c 'does not depend on any axioms' <<<"$log") == 7 ]]
[[ $(grep -Fc 'depends on axioms: [propext, Classical.choice, Quot.sound]' <<<"$log") == 3 ]]
[[ $(grep -Fc 'depends on axioms: [propext, Quot.sound]' <<<"$log") == 3 ]]
if grep -Eq 'sorryAx|warning:|error:' <<<"$log"; then exit 1; fi
temp=$(mktemp -d)
trap 'python3 -c "import shutil,sys;shutil.rmtree(sys.argv[1])" "$temp"' EXIT
cp *.py template.html "$temp/"
cp -r evidence "$temp/"
(
    cd "$temp"
    if [[ $FULL == 1 ]]; then
        python3 atlas.py | diff -u evidence/atlas.txt -
        python3 -u adaptive.py | diff -u evidence/search.txt -
        echo "Atlas and optimal search reproduced"
    fi
    python3 check.py
    python3 growth.py
    python3 pins.py
    python3 probes.py
    python3 - <<'PY'
from adaptive import *
ds=observations()
D=np.concatenate(ds)
labels=np.repeat(np.arange(3),list(map(len,ds)))
for kind,depth in (('contact',15),('distance',9)):
    t=json.loads(Path('evidence/'+kind+'.json').read_text())
    print(kind,'policy')
    assert validate(t,D,labels,kind=='contact')==depth
PY
    if [[ $CHECK_PLATES == 1 ]]; then python3 plates.py; fi
)
for name in graphs.txt atlas.tsv pins.tsv path.json frames.json panels.json distance.json contact.json; do
    cmp "evidence/$name" "$temp/evidence/$name"
done
echo "Evidence matches"
if [[ $CHECK_PLATES == 1 ]]; then
    diff -qr plates "$temp/plates"
    cmp index.html "$temp/index.html"
    echo "Four plate files and offline lab reproduced byte for byte"
fi
if [[ $CHECK_UI == 1 ]]; then python3 browser_check.py; fi
echo "Replay complete"

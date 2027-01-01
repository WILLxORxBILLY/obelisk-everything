#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
build=$(realpath "${1:?absolute path to the pinned build}")
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang" CORE="$build/finite"
export PYTHONPATH=../discovery-care:../discovery-speed:../discovery-compact:../discovery-marker:../force-discovery:../discovery-self
F=../discovery-marker/machine/raw.bin
d=$(mktemp -d)
echo "$d"
sha256sum --quiet -c SHA256SUMS
if [[ "${2:-}" != --short ]]; then python3 -B rebuild.py; fi
lean Interface.lean | diff -u Interface.log -
OUT="$d/decoder" python3 -B decoder.py next/t1/net.json "$F"
diff -qr minimum "$d/decoder"
OUT="$d/freedom" python3 -B freedom.py
diff -qr freedom "$d/freedom"
OUT="$d/re" python3 -B refit.py guard/g7/net.json
diff -qr re "$d/re"
for data in 'trials ../discovery-speed/derive/min.json d1 d3 d7' 'next ../discovery-speed/derive/min.json t1 t7 f3' 'third minimum/net.json g1 g3 g7' 'guard freedom/smallNet.json g1 g3 g7' 'low low/min.json min1 min3' 'low low/small.json small1 small3'; do
  read -r dir input plans <<< "$data"
  args=()
  for i in $plans; do args+=("$dir/$i"); done
  OUT="$d/cert" python3 -B ../discovery-care/certify.py "$input" "$F" "${args[@]}"
done
OUT="$d/native" python3 -B verify_native.py re/net.json
diff -qr native "$d/native"
OUT="$d/witness" python3 -B witness.py
diff -qr witness "$d/witness"
OUT="$d/47" python3 -S -B quotient.py "$F" --free
OUT="$d/53" python3 -S -B quotient.py "$F"
for n in 47 53; do diff -qr "direct$n" "$d/$n"; done
OUT="$d/deploy" python3 -B charge.py "$d/deployment.json" python3 -S -B deploy.py "$F"
cmp "$d/deploy/direct.h" direct47/direct.h
for m in match race; do
  OUT="$d/$m" python3 -B charge.py "$d/$m.json" python3 -B "$m.py"
  for h in "$m"/*.h; do cmp "$h" "$d/$h"; done
done
python3 -B - "$d" <<'PY'
from pathlib import Path
import json,sys
for m in ['match','race']:
    a,b=[json.loads((Path(p)/m/'results.json').read_text()) for p in ['.',sys.argv[1]]]
    assert a['checks']==b['checks'] and a['plans']==b['plans']
    assert [x['source'] for x in a['compiles']]==[x['source'] for x in b['compiles']]
PY
python3 -B portable.py "$d/build.py"
cmp standalone/build.py "$d/build.py"
cmp standalone/raw.bin "$F"
python3 -I -S "$d/build.py" standalone/raw.bin "$d/isolated"
cmp "$d/isolated/direct.h" direct47/direct.h
cmp "$d/isolated/coordinates.json" direct47/coordinates.json
python3 -B plot.py
sha256sum --quiet -c SHA256SUMS
echo 'Replay complete'

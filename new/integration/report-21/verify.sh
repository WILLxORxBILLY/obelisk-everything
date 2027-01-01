#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE PYTHONPATH LEAN_PATH OB_PATH
export LC_ALL=C.UTF-8
: "${OBELISK:?Set OBELISK to obelisk-lang or run replay-engine.sh}"
python3 --version
lean --version
node --version
sha256sum --check inputs/sha256
python3 -B - <<'SCRIPT'
import gzip,subprocess,tempfile,pathlib
p=pathlib.Path('inputs/mixed-contact-concurrency-replay.js.gz')
with tempfile.TemporaryDirectory() as d:
    q=pathlib.Path(d,'mixed.js')
    q.write_bytes(gzip.decompress(p.read_bytes()))
    assert subprocess.check_output(['node',str(q)])==p.with_suffix('').with_suffix('.json').read_bytes()
SCRIPT
echo "exact peer replay · mixed signs"
for f in inputs/*-replay.js;do
    node "$f" | cmp - "${f%js}json"
    echo "exact peer replay $f"
done
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' Price.lean;then exit 1;fi
lean -DwarningAsError=true -j2 Price.lean
for f in experiment volume join six price native;do python3 -B "$f.py";done
python3 -B build.py
if [[ "${1:-}" == --render ]];then python3 -B render.py;fi
echo 'PASS · Integration 21'

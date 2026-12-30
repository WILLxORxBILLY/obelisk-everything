#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${B:?Export the absolute path to the pinned obelisk-lang binary.}"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
mkdir -p evidence
sha256sum -c sources.sha256
python3 --version
lean --version
if grep -En '\b(sorry|admit|axiom|native_decide)\b' Production.lean upstream/{Covers.def,ForceDictionary.lean,Bridge.prefix}; then exit 1; fi
python3 -B - <<'PY' | tee evidence/lean.log
from tempfile import TemporaryDirectory
from pathlib import Path
from subprocess import run
import os
# Import just the universal Covers definition. Keep the dictionary body untouched.
canon = Path('upstream/ForceDictionary.lean').read_text()
assert canon.startswith('import UnifiedDots\n')
canon = canon.removeprefix('import UnifiedDots\n')
peer = Path('upstream/Bridge.prefix').read_text()
peer = peer.replace('\nlemma ', '\ntheorem ')
code = ('import Std\nnamespace ObeliskUnified\n'+Path('upstream/Covers.def').read_text()+
        'end ObeliskUnified\n'+canon+peer+'\nend ObeliskBridge\n')
with TemporaryDirectory() as d:
    Path(d,'Bridge.lean').write_text(code)
    Path(d,'Production.lean').write_bytes(Path('Production.lean').read_bytes())
    for args in [['-o','Bridge.olean','Bridge.lean'],['Production.lean']]:
        run(['lean','-j2','-DwarningAsError=true',*args],cwd=d,
            env=dict(os.environ,LEAN_PATH=d),check=True)
PY
if grep -q 'sorryAx' evidence/lean.log; then exit 1; fi
test "$(grep -c '^.Production\.' evidence/lean.log)" = 7
# audit.py sources() compares all saved extracts to git show when CHECK_REFS=1.
export CHECK_REFS="${CHECK_REFS:-0}"
python3 -B audit.py | tee evidence/audit.log
{
    python3 -B ../../boundary/native.py Production.obl
    (cd upstream && python3 -B ../../../boundary/native.py Guard.obl)
} | tee evidence/native.log

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${B:?Set B to the absolute path of the native interpreter}"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
python3 --version
lean --version
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' ./*.lean ../../primitive/Joint.lean; then exit 1; fi
python3 - <<'PY'
import os, tempfile, subprocess
from pathlib import Path
with tempfile.TemporaryDirectory() as work:
    opts = ['lean','-j2','-DwarningAsError=true']
    src = Path('../../primitive')
    base = subprocess.run(opts+['-o',work+'/Joint.olean','Joint.lean'],cwd=src,
                          text=True,stdout=subprocess.PIPE,check=True)
    assert 'sorryAx' not in base.stdout
    assert base.stdout==(src/'evidence/joint.log').read_text()
    print('Replayed Report 12 Joint.lean, all dependency lines match.',flush=True)
    for target in ('Criterion.lean','Switch.lean'):
        result = subprocess.run(opts+[target],env={**os.environ,'LEAN_PATH':work},
                                text=True,stdout=subprocess.PIPE)
        print(result.stdout,end='',flush=True)
        result.check_returncode()
        assert 'sorryAx' not in result.stdout
PY
python3 audit.py
python3 ../../boundary/native.py Original.obl Switched.obl

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
: "${B:?Set B to the native interpreter built from ../../build-native.sh}"
lean --version
python3 --version
printf '%s  Peer.lean\n' 217b28559cf6c8b7944a7f3899bf50abf90dc744ca80a4342235f833f4448008 | sha256sum -c -
if git cat-file -e c6695e0bcc10e15bf286e930238f2a6644490bd6:new/fork-beal/after/glue/Context.lean 2>/dev/null; then
  git show c6695e0bcc10e15bf286e930238f2a6644490bd6:new/fork-beal/after/glue/Context.lean | cmp - Peer.lean
  echo 'Exact cross-branch source verified against c6695e0b'
fi
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' ./*.lean; then exit 1; fi
python3 - <<'PY'
from tempfile import TemporaryDirectory
from subprocess import run
from os import environ
with TemporaryDirectory() as tmp:
    for name,flags in [('Peer',['-o',tmp+'/Peer.olean']),('Descent',[])]:
        p=run(['lean','-j2','-DwarningAsError=true',*flags,name+'.lean'],env={**environ,'LEAN_PATH':tmp},text=True,stdout=-1)
        print(p.stdout,end='')
        p.check_returncode()
        assert 'sorryAx' not in p.stdout
PY
python3 check.py
python3 ../../boundary/native.py PathLocal.obl Path.obl
echo 'Exit 0'

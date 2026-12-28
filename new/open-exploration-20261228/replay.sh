#!/bin/sh
# Run from this directory. B is the executable built as in LOG.md.
set -eu
: "${B:?Set B to an absolute obelisk-lang path}"
here=$(pwd)
work=$(mktemp -d "${TMPDIR:-$here}/signed-check.XXXXXXXX")
echo "Isolated files in $work"
pin=b8e969c9557e1bc8e88e1162436ba6d407d86ddd
git show "$pin:obl-20261223/checks/Futures.lean" > "$work/Futures.lean"
cp Capacity.lean Agreement.lean ActionLaw.lean "$work/"
(
  cd "$work"
  lean --version
  lean -o Futures.olean Futures.lean
  lean -o Capacity.olean Capacity.lean
  LEAN_PATH=. lean Agreement.lean
  lean ActionLaw.lean
)
python3 --version
python3 -I signed.py > "$work/signed.log"
diff -u signed.log "$work/signed.log"
python3 -B verify.py
python3 -B Families.py
python3 -B Extra.py
python3 -B Action.py > "$work/action.log"
diff -u action.log "$work/action.log"
python3 -B Unique.py
python3 -B Selection.py
python3 -B Reports.py
python3 -I - "$B" "$work" <<'PY'
import json, subprocess, sys
from pathlib import Path
binary, directory = sys.argv[1:]
for name in ('Tail.obl','Fibre.obl','Quartet.obl','Roots.obl','Steering.obl','Necessary.obl'):
    def run(path):
        r = subprocess.run([binary, 'run', str(path)], capture_output=True, text=True)
        return r.returncode, json.loads(r.stdout)['payload']['result']
    lines = Path(name).read_text().splitlines()
    rc, base = run(name)
    assert rc == 0 and base['all_satisfied']
    checked = 0
    for i, line in enumerate(lines):
        if line.startswith(('prove ', 'refute ')):
            rev = ('prove' if line.startswith('refute') else 'refute') + line[line.index(' '):]
            path = Path(directory) / name
            path.write_text('\n'.join(lines[:i]+[rev]+lines[i+1:])+'\n')
            rc, bad = run(path)
            assert not bad['all_satisfied']
            assert [j['index'] for j in bad['judgments'] if not j['satisfied']] == [checked]
            checked += 1
    assert len(base['judgments']) == checked
    print(name, checked, 'passed and individually reversed')
PY

set -eu
source env.sh
bash check.sh
python3 -B ../../obelisk-v7/engine/emergence/check.py > controls/emergence.log
bash test.sh
python3 -B live.py > live.log
python3 -B calc.py > calc.log
python3 -B provenance.py
python3 -B - <<'PY'
from pathlib import Path
log=Path('proof.log').read_text().splitlines()
assert len(log)==22
for s in log:
 assert 'does not depend on any axioms' in s or ('depends on axioms: [' in s and set(s.split('[')[1][:-1].split(', '))<={'propext','Quot.sound','Classical.choice'})
print('passed')
PY

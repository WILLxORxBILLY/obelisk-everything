"""Use the same historical compiler and individual negative controls on Colour."""
from pathlib import Path
import sys
import json
from collections import Counter
if not __debug__:raise RuntimeError('use assertions')
src=Path('native/native.py').read_text().split('with tempfile.TemporaryDirectory(')[0]
exec(compile(src,'native/native.py','exec'))
with tempfile.TemporaryDirectory(dir=os.environ.get('TMPDIR')) as temp:
    y=check('Colour',Path(temp))
p=json.loads(Path('data.json').read_text())
cells=Counter();phase=Counter()
for i,x in enumerate(p['X']):
    assert y['xh'][x]==y['yh'][x]==p['h'][i]==y['liftC'][x]^y['baseC'][x]
    assert y['xb0'][x]==p['t'][i]
    v=y['xc0'][x]+2*y['xc1'][x]
    assert v==2*y['yc0'][x]+y['yc1'][x]
    cells[v,p['h'][i]]+=1
    phase[v]+=1
assert max(phase.values())==194 and all(cells[v,1]==cells[v,0]for v in phase)
print('512 weighted starts using native outputs',sorted(cells.items()))

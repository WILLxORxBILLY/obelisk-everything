"""Read only JSON from the pinned peer commits. No peer code execution."""
from pathlib import Path
import subprocess as sp,sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from pairfold import *
assert __debug__
heads={h[:8]:h for h,branch in map(str.split,Path('peers.txt').read_text().splitlines())}
def read(pin,path):
    return sp.check_output(['git','show',heads[pin]+':new/'+path])
for h,p in [('af9dbf8e','entropy-geometric-frontier-20261228/sync/pair'),
            ('0e5b2ed9','open-exploration-20261228/finster/survivors/observer')]:
    assert read(h,p+'/six.json')==Path('six.json').read_bytes()
    print(h,p,'identical packet')
P=plan(5)
M=physical(5,P)
H=json.loads(read('65a36ac9','hidden-return/15/data/walk.json'))
assert H['installed']==[[str(v)for v in row]for row in M]
B=json.loads(read('c26764e3','blueprint-pairfold/evidence/ledger.json'))
assert B['matrix']==rows(5,P) and B['schedule']==[[t,i+1]for t,i in P]
R=json.loads(read('6a5b6b95','relational-origin/obligation/run.json'))
for j,(a,b) in enumerate(cells(5)):
    for sign in [1,-1]:
        k=R['names'].index(('+'if sign>0 else '-')+str(a+1)+str(b+1))
        assert [F(sign*(v[k]-v[0]),512) for v in R['receipts']]==[r[j]for r in M]
print('Hidden Return physical matrix, Blueprint integer matrix, Origin signed increments')
J=json.loads(read('b7d05306','fork-beal/after/lift/pair.json'))
assert len(J['pairs'])==10
for p in J['pairs']:
    assert p['rows']==rows(5,[(t,i-1) for t in range(1,6) for i in p['taps']])
print('Fork Beal five-tick design, all ten tap pairs')

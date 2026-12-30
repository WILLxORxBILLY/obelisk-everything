"""The entire incoming star of the rank-six ten-call effect 1 -> 4."""
from pathlib import Path
from hashlib import sha256
import json,subprocess as sp,sys
bins,engine,tmp=map(lambda p:Path(p).resolve(),sys.argv[1:])
tmp.mkdir(parents=True,exist_ok=True)
def invoke(mode,rows):
    q=tmp/f'six{mode}.obl'
    path=tmp/f'bound{mode}.obl'
    doc=json.loads(sp.check_output([bins/'wire',engine,q,path],input=json.dumps(rows).encode()))
    b=path.read_bytes()
    assert sha256(b).hexdigest()==doc['source']
    assert b[b.index(b'read w'):]==q.read_bytes()[q.read_bytes().index(b'read w'):]
    print(json.dumps(dict(op=mode,inputs=rows,products=b.count(b'change('),xor=b.count(b'other('),
                         bytes=len(b),**doc),separators=(',',':')))
    return doc['rows']
for mode in ['push','pop']:
    (tmp/f'six{mode}.obl').write_bytes(sp.check_output([bins/'emit','6','9',mode],input=b'[[0,0,0]]'))
limit=16862860541952
ordinals=[0,limit//2,2**43,limit-1,limit,2**44-1]
pred=invoke('pop',[[0,j,0] for j in ordinals])
assert [r[-1] for r in pred]==[1,1,1,1,0,0]
raw=[r[:3] for r in pred[:4]]
output=invoke('push',raw+[raw[0][:2]+[0]])
assert [r[-1] for r in output]==[1,1,1,1,0]
assert output[:4]==[[0,j,0,2,5,1] for j in ordinals[:4]]

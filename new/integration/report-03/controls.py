"""Exact checks of the signed December expression, the possible masks and an entropy telescope."""
from pathlib import Path
from collections import Counter
from math import log2
from itertools import product
from sympy import Matrix
import json,hashlib,sys
raw=Path('Return.obl').read_bytes()
assert hashlib.sha256(raw).hexdigest()=='1e5d9cdabd099d953e708bd92d6978c237d09d4dee7c4a45f3e7c0edcf711189'
expected=json.loads(next(l.split(' = ')[1] for l in raw.decode().splitlines() if l.startswith('read expected')))
def response(x):
    a,b,c,d,u,v=map(int,format(x,'06b'))
    s,t=a^b,c^d
    return ((1-s*t)*u*v)^((1-s)*(1-t)*(a^c))
vals=list(map(response,range(64)))
assert vals==expected and sum(vals)==16 and sum(vals[1::2])==12
masks=[]
for mask in range(64):
    cols=[i for i in range(64) if i&mask==i]
    rows=[tuple(vals[x^i] for i in cols) for x in range(64)]
    labels=[rows.index(row) for row in rows]
    for a in cols:
        # Exact congruence and the returned physical word.
        assert all(labels[x^a]==labels[labels[x]^a] for x in range(64))
    rank=Matrix([[1,*row] for row in set(rows)]).rank()
    masks.append(dict(mask=mask,rows=len(set(rows)),rank=rank,labels=labels))
assert [(masks[i]['rows'],masks[i]['rank']) for i in (0,1,3,63)]==[(2,2),(4,3),(9,5),(32,25)]
assert [i for i in range(64) if masks[63]['labels'][i]==0]==[0,60]
# At time t, retain a complete row label plus either no unused sign or its full value.
# Undo the last step with its supplied letter. Conditional counts are powers of two.
def entropy(rows):
    c=Counter(rows)
    n=len(rows)
    assert n.bit_count()==1 and all(k.bit_count()==1 for k in c.values())
    v=sum(k*((n.bit_length()-1)-(k.bit_length()-1)) for k in c.values())
    assert v%n==0
    return v//n
def run(plan):
    states=[(0,())]; total=0; sums=[]
    for t,extra in enumerate(plan,1):
        cases=[]
        for j,a,c in product(range(2),repeat=3):
            prev={}
            for i,tape in states:
                s,l=(c,a) if i else (a,c)
                out=(j,tape+((i,s,l if extra else None),))
                assert prev.setdefault(out,(i,tape))==(i,tape)
                cases.append((j,i,s,l,out))
        states=[x[-1] for x in cases]
        def H(ids):return entropy([tuple(x[i] for i in ids) for x in cases])
        curr=H([0,4])-H([0])
        info=curr-H([0,1,2,3,4])+H([0,1,2,3])
        eta=H([0,1,2,4])-H([0,1,2])-H([0,1,2,3,4])+H([0,1,2,3])
        total+=info
        assert eta==extra and curr==total and info==1+(t>1)+extra
        sums.append([curr,info,eta])
    return sums
cases={w:run(list(map(int,w))) for w in ['00000','11111','00101']}
file=Path('data/controls.json')
s=json.dumps(dict(answer=vals,masks=masks,telescope=cases),separators=(',',':'))+'\n'
if '--write' in sys.argv:file.write_text(s)
assert file.read_text()==s
print('Exact 64 signed starts x 64 authorized flip subsets, 3 entropy telescopes through depth 5')

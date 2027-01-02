"""Independent small controls for the three cross-archive bridges."""
import subprocess,io,zipfile,hashlib
from itertools import product
from collections import Counter
pin='d92abba426b55635cc47e15e88d22c280556e9bf'
def read(path):return subprocess.check_output(['git','show',pin+':'+path])
for f,folder,docs in [('routing-relational-quotient','computation',['odd-routing/Permissions.md','odd-routing/Persistent.lean']),('recursive-memory-observation','memory-and-records',['continuation-readout/whole-theory/Joint.md']),('public-record-invariant-recovery','outside-problems',['public-record-magic-limit/README.md'])]:
    with zipfile.ZipFile(io.BytesIO(read('5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-'+f+'-20261223.zip'))) as z:
        for d in docs:
            doc=z.read('exact/sources/worktree/'+d)
            print(d,hashlib.sha256(doc).hexdigest(),len(doc),'matches loose',doc==read('3-studies/'+folder+'/'+d))
def check(v,t):return int(v and t and v!=t)
def step(v,h,t):return v^t,h^check(v,t)^(2*check(v,t%3+1))
for v,h,t in product(range(4),range(4),range(1,4)):
    value=step(*step(v,h,t),t)
    assert value==(v,h^2)
    assert step(*step(*value,t),t)==(v,h)
print('48 hidden-register active double and quadruple writes PASS')
def make(r,b,x):
    code=''.join('AB' if i=='A' else 'BA' for i in x)
    return (code+'AA' if b else 'AA'+code)+r
def scan(x):
    return x[-1] if len(x)%2 else '',int(x[0]!=x[1]),''.join(a for a,b in zip(x[::2],x[1::2]) if a!=b)
for d in range(1,6):
    words=set()
    for rs in product(['','A','B'],repeat=d):
        hist=set()
        for bs in product([0,1],repeat=d):
            x='A'
            for r,b in reversed(list(zip(rs,bs))):x=make(r,b,x)
            words.add(x);hist.add((x.count('A'),x.count('B')))
            for r,b in zip(rs,bs):
                p,e,x=scan(x)
                assert (p,e)==(r,b)
            assert x=='A'
        assert len(hist)==1
    assert len(words)==6**d
    print('depth',d,'preparations',len(words),'per fixed pending string',2**d)

"""Independently multiply the signed permutations, including their scalar signs."""
import json
import numpy as np
from itertools import product
from collections import Counter
from pathlib import Path
from bridge import write
S=json.loads(Path('data/triple.json').read_text())
def mat(x,z,n):
    return np.array([(-1)**(i&z).bit_count()*((i^x)+1)for i in range(n)],dtype=np.int32)
def mul(a,b):return np.sign(b)*a[np.abs(b)-1]
def key(a):
    a=a*np.sign(a[0])
    x=int(a[0]-1)
    z=sum((1<<k)*int(a[1<<k]<0)for k in range(7))
    assert np.array_equal(mat(x,z,128),a)
    return x+128*z
R=[[mat(x,z,512 if j==3 else 128)for x,z in L]for j,L in enumerate(S['pauli'])]
for row in R:
    for i,a in enumerate(row[1:],1):
        assert np.array_equal(mul(a,a),-row[0])
        for b in row[1:i]:assert np.array_equal(mul(a,b),-mul(b,a))
W=[mul(a,mul(b,c)) for a,b,c in product(*R[:3])]
labels=np.array(list(map(key,W)),dtype=np.uint16)
assert len(set(labels))==4096
# Recover the 16 signed permutation tags directly from their action.
tags=[(int(abs(t[0])-1)>>7,int(t[128]<0)+2*int(t[256]<0))for t in R[3]]
assert len(set(tags))==16
# Nonzero shifts vanish on the trace; evaluate all remaining character sums.
for z in range(128):
    m=mat(0,z,128)
    assert sum(np.sign(m))==128*int(z==0)
h=np.bincount((labels[:,None]^labels[None,:]).ravel(),minlength=16384)
assert h[0]==4096 and np.all(h>0)
# Every off-diagonal product is traceless, and the products span all matrices.
hist={int(k):v for k,v in sorted(Counter(h[1:]).items())}
# Signed count and a deliberate invalid extension with no square correction.
bad=[]
for i,(x,z) in enumerate(S['pauli'][0]):
    bad.append(int(((x&z).bit_count()+((i&3)&(i>>2)).bit_count())%2))
assert sum(not i for i in bad[1:])==6
print('All 4096 signed permutations, 16777216 differences, span',len(h),'minimum multiplicity',int(h.min()),'naive bad squares',6)
write('audit',dict(hist=hist,naive=bad,negative=sum(int(m[0]<0)for m in W),tags=tags))

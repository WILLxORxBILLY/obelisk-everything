"""Independent rational audit of reducing layers. Coordinates are unnormalized integers."""
import numpy as np
from itertools import product
import json
S=[3,7,11,12,13,14]
V=list(range(16));w=6
H=np.array([[1-2*((i&j).bit_count()%2) for i in S]for j in V],dtype=np.int64)
I=np.eye(w,dtype=np.int64)
assert np.array_equal(H.T@H,16*I)
assert set((H@H.T).flatten())=={-2,2,6}
# Three writes on the six-coordinate bank. E_t = 6^(3-t) times support projection.
T=3;empty=np.ones((w,w),dtype=np.int64)
def power(n,mat):
    P=np.ones((1,1),dtype=np.int64)
    for i in range(n):P=np.kron(P,mat)
    return P
def prodword(xs):
    z=np.ones(1,dtype=np.int64)
    for x in xs:z=np.kron(z,H[x])
    return z
evidence=[]
for t in range(1,4):
    A=np.kron(power(t,I),power(T-t,empty))
    # Construct actual word states, with the most recent letter in the front slot.
    U=np.stack([prodword([*reversed(x)]+[0]*(T-t))for x in product(V,repeat=t)])
    assert np.array_equal(U.T@U,16**t*A)
    # All E_t commute with all 16 return projectors; restricted traces and overlaps.
    data=[]
    for x in V:
        P=np.outer(H[x],H[x])
        F=np.kron(P,power(T-1,I))
        L=np.kron(P,np.kron(power(t-1,I),power(T-t,empty)))
        assert np.array_equal(F@A,L) and np.array_equal(A@F,L)
        assert np.array_equal(L@L,L*w**(T-t+1))
        assert L.trace()==w**T
        data.append(L)
    g=np.stack(data).reshape(16,-1)
    diag=w**(t-1)*w**(2*(T-t+1))
    assert np.array_equal(g@g.T,diag//9*(np.ones((16,16),dtype=np.int64)+8*np.eye(16,dtype=np.int64)))
    evidence.append(dict(t=t,dimension=w**t,rank=w**(t-1),histories=len(U),scaledGramDiagonal=diag))
# Which grade query distinguishes an omitted visible charge axis?
from pathlib import Path
d=json.loads(Path('data/bank.json').read_text())
A=[i for i,q in enumerate(d['Q']) if q]
span={0}
for i in A:span|={x^i for x in span}
assert len(span)==256
assert len(d['orbitPaths'])==120
print(json.dumps(dict(axes=S,layers=evidence,total=sum(p['histories']for p in evidence),span=len(span),
                      sharp={h:[h*(240**t) for t in (1,2,3)]for h in [1,16,425,7680,10920]}),indent=1))

"""Optional separate E-set service. Normalize 8 independent signs, then BFS modulo translations."""
from bank import *
from compiler import eliminate
import json,sys
S=[x for x in V if x and not q(x)]
seed=int('6910b08288e01000a4484420868b8234c908865927c48c421ad8a04004140000',16)
assert len(S)==135 and all(x in S for x in bits(seed))
piv=Basis()
for x in S:piv.add(x)
def pack(row,W):return sum((row>>x&1)<<i for i,x in enumerate(W))
def normalize(f):return f^tr[pack(f,piv.cols)]
tr={}
for r in V:
    vec=sum(B(r,x)<<x for x in S)
    tr[pack(vec,piv.cols)]=vec
assert len(tr)==256
def act(a,f):
    return sum((((f>>x)&1)^(B(a,x)*eta(a,x)))<<T(a,x) for x in S)
L=[normalize(seed)]
seen=set(L)
for g in L:
    for a in E:
        h=normalize(act(a,g))
        if h not in seen:
            seen.add(h)
            L.append(h)
assert len(L)==240
aff=Basis()
for g in L: aff.add(pack(g^L[0],S))
for t in tr.values(): aff.add(pack(t,S))
assert len(aff.cols)==51
print('representatives',len(L),'affine dimension',len(aff.cols))
# Choose free wire coordinates from pivot positions of the row space.
I=sorted(aff.rows)
def code(f):return pack(pack(f^L[0],S),I)
points=[L[0]]
b=Basis()
for g in [*L,*(L[0]^t for t in tr.values())]:
    if b.add(code(g)):points.append(g)
n=len(I)
assert len(points)==n+1
cols=Basis()
for i in range(n):
    assert cols.add(sum((code(g)>>i&1)<<j for j,g in enumerate(points[1:])))
gates={}
for a in A:
    first=code(act(a,L[0]))
    v=[code(act(a,g))^first for g in points[1:]]
    rows=[cols.coeff(sum((x>>i&1)<<j for j,x in enumerate(v))) for i in range(n)]
    ops=eliminate(rows)+[('X',i) for i in bits(first)]
    gates[str(a)]=ops
    for g in [*L,*(L[0]^t for t in tr.values())]:
        h=act(a,g)
        assert normalize(h) in seen
        x=code(g)
        y=first^sum(parity(x&r)<<i for i,r in enumerate(rows))
        assert y==code(h)
print('affine transport gates',min(map(len,gates.values())),max(map(len,gates.values())))
if len(sys.argv)>1:
    with open(sys.argv[1],'w') as f: json.dump({'sign_masks':[S[i] for i in I],'origin':hex(L[0]),'operations':gates},f)

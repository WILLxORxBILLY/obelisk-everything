"""Maximum hidden address controls on an installed comparison space."""
from pathlib import Path
from collections import Counter
from math import factorial
import runpy
import json

if not __debug__:raise RuntimeError('enable assertions')
src=runpy.run_path(str(Path(__file__).with_name('physical.py')))
bit,raw,dual,study,c,h,t=(src[k] for k in ['bit','raw','dual','study','c','h','t'])

def basis(columns):
    pivots={}
    for j,x in enumerate(columns):
        a=1<<j
        while x:
            k=x.bit_length()
            if k not in pivots:
                pivots[k]=x,a
                break
            y,b=pivots[k]
            a^=b
            x^=y
    return pivots

def actor(B,x):
    a=0
    while x:
        y,b=B[x.bit_length()]
        x^=y
        a^=b
    return a

def row(indices):return sum(1<<i for i in indices)
s=[int(i) for i in (study/'cycle/winner.txt').read_text().strip()]
split=[u for u in range(256) if s[u]!=s[u+256]]
pos=[u for u in range(256) if s[u]==s[u+256]==0]
neg=[u for u in range(256) if s[u]==s[u+256]==1]
assert len(s)==512 and split==[u for u in range(256) if u&8] and len(pos)==len(neg)==64
assert Counter(u%8 for u in split)==Counter({j:16 for j in range(8)})
for z in range(129):
    assert 192-(z+1)//2+1+z//16<=193-(z!=0)
pairs=[(i,i+256) for i in split]+[(u+j,v+j) for u,v in zip(pos,neg) for j in (0,256)]
assert sorted(i for p in pairs for i in p)==list(range(512))
assert all(s[i]!=s[j] for i,j in pairs)
# One indicator per connected component and one common orientation.
H=[row([u,u+256]) for u in split]+[row([u,v,u+256,v+256]) for u,v in zip(pos,neg)]
H.append(row([u+256 for u in pos+neg]))
assert len(H)==len(basis(H))==193
assert all((f>>i^f>>j)&1==0 for f in H for i,j in pairs)
labels={i:k for k,(i,j) in enumerate(pairs)}
labels.update({j:k for k,(i,j) in enumerate(pairs)})
short=[row(i for i in labels if (labels[i]>>j)&1) for j in range(8)]
assert len(basis(H+short))==193
assert Counter(sum(((f>>i)&1)<<j for j,f in enumerate(short)) for i in range(512))==Counter({j:2 for j in range(256)})
delayed=[row(range(j,512,32)) for j in range(32)]
assert all(sum(s[i] for i in range(j,512,32))==8 for j in range(32))
print('Upper bound and one attaining matching | 128 split, 64 double +, 64 double -')
print('Distinct maximal partitions',factorial(64)*2**64)

offsets=[c^raw(0,1<<j) for j in range(3)]
for fname in ['install','design']:
    data=json.loads((study/'prepare'/(fname+'.json')).read_text())
    Q=data['phase']
    assert [q&1 for q in Q]==s
    V=[int(v,16) for v in data['private']]
    X=[raw(q,0)^t^((v&((1<<254)-1))<<12)^(h*(v>>254)) for q,v in zip(Q,V)]
    assert len(X)==512 and len(basis(X))==265
    assert len(basis([X[i]^X[j] for i,j in pairs]))==72
    L=list(map(dual,X+offsets))
    B=basis([row(i for i,v in enumerate(L) if (v>>j)&1) for j in range(535)])
    assert len(B)==268
    for f in H+short+delayed:
        a=actor(B,f)
        for j,d in enumerate(offsets):
            b=a^d
            A,C=dual(a),dual(b)
            assert all(bit(A&z)==bit(C&z)==0 for z in offsets)
            for i,x in enumerate(X):
                y=x^(bit(A&x)*a)
                out=y^(bit(C&y)*b)
                assert out==x^(((f>>i)&1)*d)
    print(fname,'rank 268, differences 72, tested 193 basis probes + 8 code bits + 32 delayed indicators')
print('PASS')

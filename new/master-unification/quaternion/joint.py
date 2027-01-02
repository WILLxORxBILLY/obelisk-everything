"""Independent checks of the cubic, sharp frames, turn laws and signed packet."""
from collections import Counter
from pathlib import Path
from itertools import product,combinations
from functools import cache
import numpy as np,json
assert __debug__
M=json.loads(Path('data/machine.json').read_text())
G,Y,rows=M['G'],range(256),M['rows']
@cache
def eta(a,b):
    return ((a&b).bit_count()+sum((r&b&((1<<i)-1)).bit_count() for i,r in enumerate(rows) if a>>i&1))%2
def B(a,b):return eta(a,b)^eta(b,a)
def q(x):return eta(x,x)
P=lambda x:sum(k<<i for i,k in enumerate(x))
X=[P(t[:4]) for t in M['charts']]
Z=[P(t[4:]) for t in M['charts']]
dot=lambda i,j:(i&j).bit_count()&1
def tri(a,b,c):return dot(X[a]&X[b],Z[c])
def old(a,b,c):return eta(c,a&b)
assert all(old(a,a,a)==tri(a,a,a)==q(a) for a in Y)
def mult(a,b):return (a^b)^(eta(a&255,b&255)<<8)
def act(a,g):
    x=g&255
    return g if not B(a,x) else mult(a,g)
def bar(x,y):return (x^y)^(4*(dot(x&3,y&3)^int(bool(x&2 and y&1))))
D=Counter()
for s,a,b,c in M['cycle']:
    for t,p in enumerate([(b,c),(bar(a,b),c),(a,bar(b,c)),(a,b)]):D[p]+=s*(-1)**t
assert not any(D.values())
def cycle(p,r,f):
    m=[0,p,r,p^r]*2
    return sum(s*f(m[a],m[b],m[c]) for s,a,b,c in M['cycle'])
pairs=[(i,j) for i in G for j in G if B(i,j)]
planes=sorted(set(tuple(sorted([i,j,i^j])) for i,j in pairs))
for f in (old,tri):
    hist=Counter(cycle(i,j,f) for i,j in pairs)
    assert all(i%2 for i in hist)
    print('closed 11-chain, all ordered hot pairs',f.__name__,sorted(hist.items()))
assert len(planes)==1120
# Classification without polynomial degree restriction.
def rank(S):
    D={}
    for x in S:
        while x:
            p=x.bit_length()
            if p not in D:D[p]=x;break
            x^=D[p]
    return len(D)
rel=[sum(1<<G.index(x) for x in p) for p in planes]
assert rank(rel)==112
print('all possible Boolean functions on the odd grades, constraint rank',rank(rel))
mons=[m for m in Y if 1<=m.bit_count()<=3]
evals=[P([int((m&x)==m) for m in mons]) for x in Y]
assert len(mons)==92 and rank([evals[i] for i in Y if not q(i)]+[evals[a]^evals[b]^evals[c] for a,b,c in planes])==84
# Conjugation action and phase-coupling formulas.
def eprime(a,b):return dot(X[a],Z[b])
axes=[1<<k for k in range(8)]
tau=[sum(eta(i,j)^eprime(i,j) for i,j in combinations(axes,2) if i&x and j&x)&1 for x in Y]
for i,j in product(Y,repeat=2):
    assert eta(i,j)^tau[i]^tau[j]^tau[i^j]==eprime(i,j)
def mu3(i,j,t,s):
    return dot((X[i]^(15*(X[i]&1)))&X[j],t&14)^((X[i]&1)*(s^tau[j]))
# δ for the 3-bit quotient frame (bits 1..3 of Z). Three independent generators suffice by multilinearity.
for i,j,k,t,s,r in product(axes,axes,axes,range(0,16,2),range(2),range(2)):
    assert tri(i,j,k)==mu3(j,k,t,r)^mu3(i^j,k,t,r)^mu3(i,j^k,t,s^r^eta(j,k))^mu3(i,j,t^Z[k],s)
print('three-bit and eight-bit response checked, gauge equality on 65536 pairs')
# Restrict a covariant common reference to a 256-state phase frame or a full regular basis.
# We check the crossed product on every generator, all basis states and the nine translation generators.
labels=range(512)
for a in G:
    p=[act(a,g) for g in labels]
    assert len(set(p))==512
    for g in labels:
        assert p[p[g]]==g^(B(a,g&255)<<8)
        assert all(p[mult(k,g)]==mult(p[k],p[g]) for k in axes+[256])
print('signed permutations, square and normalizer relations',len(G)*512)
# All silent transvections cannot be made scalar-square and braid compatible by Z tagging.
S=[1,7,8,14,97,103,104,110]
assert all(i in G and not B(i,j) for i in S for j in S) and rank(S)==4
assert all(any(B(a,t) and B(c,t) for t in G) for a in G for c in G)
print('obstruction on a silent eight, nullity',len(S)-rank(S))
# Action on all oriented states. Check that full return splits and clean meter are distinct.
am,cm,km=map(M['maps'].get,'ACK')
cases=M['cases'];packet='AKCK'*4
counts=[]
for l in range(17):
    z=range(480)
    for p in packet[:l]:z=[M['maps'][p][i] for i in z]
    counts.append(sum(i==k for i,k in enumerate(z)))
assert counts[0]==counts[16]==480 and max(counts[1:16])<480
print('classical packet prefix returns',counts)
# Exact R word multiplication, numerator divided by sqrt(2)^n.
def rotations(word):
    d={0:1}
    for a in word:
        nxt=Counter(d)
        for x,c in d.items():nxt[x^a]+=c*(-1)**eta(a,x)
        d={x:t for x,t in nxt.items() if t}
    return d
for hit in (False,True):
    word=[1 if p=='A' else 7 for p in packet.replace('K','AC' if hit else '')]
    assert rotations(word)=={0:1<<(len(word)//2)}
    assert all(act(a,act(a,g))==g^(B(a,g&255)<<8) for a in [1,7] for g in labels)
    print('synchronous R packet',int(hit),len(word),rotations(word))
# Two alternating directions. Swapping orders on data has no minus sign here.
assert rotations([1,7])==rotations([7,1])
assert rotations([1,1,7,7])=={6:4*(-1)**eta(7,1)}
# If a common terminal record retains the mark and all nine translated directions, every axis of it is necessary.
for x in Y:
    assert [B(a,x) for a in axes]==[sum((x&(rows[i])).bit_count() for i in [k])%2 for k in range(8)]
assert len({tuple(B(a,x) for a in axes) for x in Y})==256
assert [tri(1,2,k) for k in Y].count(1) in (0,128)
# Prefix stability check for silent controller after arbitrary grade movement.
g=next(x for x in G if B(1,x)==B(7,x)==0)
assert g==1 and cases[am[0]][0]==cases[cm[0]][0]==g
assert cm[0]==1 and am[0]==3 and cm[am[0]]==3
print('silent fibre Pauli pair',cases[:4],'PASS')
Path('data/packet.json').write_text(json.dumps(counts)+'\n')
# Full coefficient invariance is strictly stronger than invariance of a class.
def tensor(i,j,k):
    return sum(1<<(64*x+8*y+z) for x in range(8) if i>>x&1
        for y in range(8) if j>>y&1 for z in range(8) if k>>z&1)
rigid=[]
for a in axes:
    F=lambda x:x^(a*B(a,x))
    for i,j,k in product(axes,repeat=3):
        rigid.append(tensor(i,j,k)^tensor(F(i),F(j),F(k)))
print('strict invariant trilinear constraint rank',rank(rigid))
assert rank(rigid)==512

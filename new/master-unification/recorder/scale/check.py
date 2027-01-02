"""Exact component checks. Read only the released Master II native outputs."""
from collections import Counter
from itertools import combinations, product
from pathlib import Path
from math import prod
import json
from sympy.combinatorics import Permutation, PermutationGroup
from sympy import Matrix

assert __debug__
data = Path(__file__).resolve().parents[2]/'routed'/'generated'
book = json.loads((data/'layers.json').read_bytes())
X = book['actors']
J = (22,41,73,134,97,146,148,104)
V = range(256)
def B(x, y):
    return sum((a&y).bit_count() for j,a in enumerate(J) if x>>j&1)&1
def q(x):
    return (x.bit_count()+sum((a&x&((1<<j)-1)).bit_count() for j,a in enumerate(J) if x>>j&1))&1
def T(a,x): return x^a*B(a,x)
A,C = 1,7
assert [q(x) for x in V]==book['charge']
assert [x for x in V if q(x)]==X
for x in X:
    assert sum(B(x,y) for y in X)==56
    assert all(sum(B(x,y)*B(z,y) for y in X)==24+4*B(x,z) for z in X if x!=z)
W = [a for a in V if not (B(a,A) or B(a,C))]
safe = [a for a in X if a in W]
def push(basis, n):
    while n:
        k = n.bit_length()
        if k not in basis:
            basis[k]=n
            return True
        n ^= basis[k]
    return False
def rank(rows):
    pivot={}
    return sum(push(pivot,r) for r in rows)
def bits(it): return sum(int(b)<<i for i,b in enumerate(it))
assert len(safe)==32 and rank(safe)==6
base=(1,7,8,19,97,128)
assert set(base)<=set(safe) and rank(base)==6
def enc(x):
    return bits(B(a,x) for a in base) | ((1^B(1,x))*B(34,x)<<6)
def orbit(x):
    return min(x,T(A,x),T(C,x),T(A,T(C,x)))
assert all((enc(x)==enc(y))==(orbit(x)==orbit(y)) for x,y in combinations(X,2))
S=sorted(set(map(enc,X)))
assert len(S)==70 and len({i&63 for i in S})==54
assert {i^j for i,j in combinations(S,2)}==set(range(1,128))
print('J8 rows',len(X),'safe affine odd',len(safe),'labels 54 ->',len(S),'differences 127')
print('orbit census by size',sorted(Counter(Counter(map(orbit,X)).values()).items()))
assert all({y for y in X if all(B(y,a)==B(x,a) for a in base)}=={x,x^1} for x in [34])
walsh=[bits((a&s).bit_count()&1 for a in range(64,128)) for s in S]
def distances(ws): return Counter((x^y).bit_count() for x,y in combinations(ws,2))
assert min(distances(walsh))==32
print('Walsh',sorted(distances(walsh).items()))
for k in range(1,64):
    d=(k+1)//2
    assert sum((d+(1<<i)-1)>>i for i in range(7))>k
# Type II Paley doubling, over F_17
R={a*a%17 for a in range(1,17)}
P=Matrix(18,18,lambda i,j: 0 if i==j else 1 if i*j==0 or ((i-j)%17 in R) else -1)
I=Matrix.eye(18)
assert P==P.T and P*P==17*I
H=(P+I).row_join(P-I).col_join((P-I).row_join(-P-I))
assert H*H.T==36*Matrix.eye(36)
paley=[bits(v==-1 for v in H.row(i)) for i in range(35)]
paley += [x^((1<<36)-1) for x in paley]
assert min(distances(paley))==18 and len(paley)==70
print('Paley',sorted(distances(paley).items()),'binary affine rank',rank(p^paley[0] for p in paley))
# Generate a basis on the actually attained 70 labels by multiplying one coordinate at a time.
unit=(1<<len(S))-1
cols=[bits((x>>i)&1 for x in S) for i in range(7)]
basis=[unit]+cols
pivots={}
assert all(push(pivots,x) for x in basis)
for x in basis:
    for y in cols:
        if push(pivots,x&y):
            basis.append(x&y)
assert len(basis)==70 and not any(push(pivots,bits((v>>j)&1 for v in paley)) for j in range(36))
print('Shared products for unrestricted interpolation',1+len(basis)-8)
# A tight analog adversary at equality, 2 known missing and 3 arbitrary errors.
for panel in [paley,walsh]:
    d=min(distances(panel));i,j=next((i,j) for i,j in combinations(panel,2) if (i^j).bit_count()==d)
    delta=[a for a in range((i^j).bit_length()) if (i^j)>>a&1]
    erased=delta[:2];E,F=delta[2:5],delta[5:8]
    left=[1-2*((i>>a)&1) for a in delta];right=[-v for v in left]
    received=[None if a in erased else r if a in E else l if a in F else 0 for a,l,r in zip(delta,left,right)]
    for code,bad in ((left,E),(right,F)):
        assert sum((v-c)**2 for a,v,c in zip(delta,received,code) if a not in bad and v!=None)==d-8
    print('Indistinguishable at g=1 e=2 t=3 squared noise',d-8)
# Exact frame states from the generated permutation group
gens=[Permutation([T(1<<i,x) for x in V]) for i in range(8)]
G=PermutationGroup(gens)
b,strong=G.schreier_sims_incremental(base=list(base)+[2])
indices=[len(PermutationGroup([g for g in strong if all(g(f)==f for f in b[:i])]).orbit(e)) for i,e in enumerate(b)]
assert indices==[120,63,30,16,6,4,4] and prod(indices)==G.order()
print('Frame indices',indices,'orbit-only',prod(indices[:-1]),'plus f',G.order())
for a in [1,7]:
    assert Permutation([T(a,x) for x in V]) in G
assert len(G.orbit(1))==len(X)
assert all(any(orbit(x)!=orbit(g(x)) for x in X) or all(g(j)==j for j in base) for g in gens)
# Check every frame update law on every original generator in the moving chart.
for g in gens:
    for x in X:
        assert all(B(g(x),g(y))==B(x,y) for y in X)
    choices={z for z in X if all(B(g(a),z)==B(a,34) for a in base)}
    assert choices=={g(34),g(35)}
    for x in X:
        for z in choices:
            assert (1-B(g(1),g(x)))*B(z,g(x))==(1-B(1,x))*B(34,x)
# Projected signed matrix algebra. All 2x2 blocks, so dimension divided by 2 gives D.
lift=json.loads((data/'lift.json').read_bytes())
xrows=[x for x,_ in lift['source'][::2]]
acts=lift['actions']
def matrix_dimension(which):
    partitions={}
    for i,x in enumerate(xrows):
        key=(B(1,x),B(7,x),B(2,x),which(x))
        partitions.setdefault(key,[]).append(i)
    dim=0
    for domain in partitions.values():
        words=[]
        for ai,ci in product(range(2),repeat=2):
            out=[]
            for i in domain:
                k=i*2
                if ai:k=acts[0][k]
                if ci:k=acts[1][k]
                out.append((k//2,1-2*(k&1)))
            words.append(out)
        gram=Matrix([[sum(a*b for (u,a),(v,b) in zip(first,second) if u==v) for first in words] for second in words])
        dim+=gram.rank()
    return dim
dims=[matrix_dimension(lookup) for lookup in [lambda x:0,lambda x:enc(x)&63,enc]]
print('Observable algebra dimensions',dims,'sharp D',[d//2 for d in dims])
assert dims==[24,240,304]
# How many common-difference pairs can the six invariant linear coordinates support?
from functools import reduce
from operator import xor
M=Counter(s&63 for s in S)
six=sorted(i>>2 for i in M if i%4==3)
assert six==[0,3,4,6,8,9] and sorted(i^j for i,j in combinations(six,2))==list(range(1,16))
max_pairs=[]
for v in range(64):
    if v==0:
        max_pairs.append(sum(n//2 for n in M.values()))
    else:
        unpaired=[i for i in range(64) for _ in range(M[i]-M[i^v])]
        max_pairs.append((70-len(unpaired))//2)
        if len(unpaired)==4:
            assert reduce(xor,unpaired)==v
assert max(max_pairs)==33
assert [v for v,m in enumerate(max_pairs) if m==33]==list(range(4,64,4))
print('Pair limit by constant six-bit difference',sorted(Counter(max_pairs).items()))

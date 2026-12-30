"""Exact shared- versus fresh-prefix laws. Run after triangles.py."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import prod
from pathlib import Path
import json

t=json.loads(Path('evidence/triangles.json').read_text())
V=range(5)
E=list(combinations(V,2))
D=list(map(tuple,t['orientations']))
faces=t['faces']
P=list(permutations(V))
A=[p for p in P if sum(p[i]>p[j] for i,j in E)%2==0]
assert len(A)==60 and len(P)==120
def move(d,p):
    return D.index(tuple(D[d][E.index(tuple(sorted((p[i],p[j]))))] for i,j in E))
def reverse(d):return D.index(tuple(1-x for x in D[d]))
orbit=[Counter(move(d,p) for p in A) for d in range(12)]
ref=D.index(tuple(int(j-i in (1,4)) for i,j in E))
opp=reverse(ref)
for d in range(12):
    assert set(orbit[d].values())=={10}
    assert set(orbit[d]).isdisjoint(orbit[reverse(d)])
    assert set(orbit[d])|set(orbit[reverse(d)])==set(range(12))
    assert set(Counter(move(d,p) for p in P).values())=={10}
def hist(d,n):
    h=Counter()
    for i,m in orbit[d].items():
        h.update({seq:m for seq in product(map(tuple,faces[i]),repeat=n)})
    return h
assert set(hist(ref,1).values())=={30} and len(hist(ref,1))==20
assert hist(ref,1)==hist(opp,1) and hist(ref,2)==hist(opp,2)
assert hist(ref,3)!=hist(opp,3)
triples=[tuple(i for i in V if i not in e) for e in E]
path=[E.index(e) for e in [(0,1),(1,2),(2,3)]]
def projection(face,k):
    return tuple(1 if j in face else -1 for j in triples[k])
M=[[F(sum(prod(projection(f,k)) for f in faces[d]),10) for k in range(10)] for d in range(12)]
def moment(d,ks):
    return sum(m*prod(M[i][k] for k in ks) for i,m in orbit[d].items())/60
spectrum=Counter()
for ks in product(range(10),repeat=3):
    a,b=moment(ref,ks),moment(opp,ks)
    assert a==-b
    degree=sorted(Counter(i for k in ks for i in E[k]).values())
    assert bool(a)==(len(set(ks))==3 and degree==[1,1,2,2])
    spectrum[a]+=1
delta=F(16,375)
assert spectrum=={delta:180,-delta:180,F(0):640}
assert [moment(d,path) for d in [ref,opp]]==[-delta,delta]
# Directly project all three tables, then compare all cells with the product statistic.
def law(d):
    out=Counter()
    for seq,m in hist(d,3).items():
        out[sum((projection(f,k) for f,k in zip(seq,path)),())]+=m
    assert sum(out.values())==60000
    return out
a,b=law(ref),law(opp)
rows=[]
for y in product((-1,1),repeat=9):
    assert F(a[y]-b[y],60000)==-2*delta*prod(y)/512
    rows.append([''.join('+' if z>0 else '-' for z in y),a[y],b[y]])
assert F(sum(abs(x-y) for _,x,y in rows),120000)==delta
out=dict(base=ref,opposite=opp,orbits=[sorted(x) for x in orbit],triples=[triples[k] for k in path],
         shared=[str(moment(d,path)) for d in range(12)],known=[str(prod(row[k] for k in path)) for row in M],
         spectrum={str(x):n for x,n in spectrum.items()},denominator=60000,
         columns=['nine signs','base count','opposite count'],cells=rows)
Path('evidence/shared.json').write_text(json.dumps(out,indent=1)+'\n')
print('12 designs x 60 even and 120 arbitrary relabelings. Two even orbits of size six.')
print('All one- and two-copy table laws equal. Ordered triple menus by exact mean',out['spectrum'])
print('01234 cycle, complement (zero based)',ref,opp,'512 cells, TV',delta,'equal-prior success',(1+delta)/2)
# The two families are opposite regular simplices of conditional third moments.
from sympy import Matrix
bases=sorted(orbit[ref])
U=Matrix([[2*x-1 for x in D[d]] for d in bases])
assert U*U.T==Matrix(6,6,lambda i,j:10 if i==j else -2)
assert U.rank()==5
def features(k):
    return Matrix([[prod(2*D[i][e]-1 for e in edges) for i in range(12)]
                   for n in range(k+1) for edges in combinations(range(10),n)])
ranks=[features(k).rank() for k in range(4)]
assert ranks==[1,6,11,12]
assert features(2).col_join(Matrix([[prod(2*u[e]-1 for e in path) for u in D]])).rank()==12
print('Gram diagonal 10, off-diagonal -2. Feature ranks',ranks,'one path closes rank 11.')

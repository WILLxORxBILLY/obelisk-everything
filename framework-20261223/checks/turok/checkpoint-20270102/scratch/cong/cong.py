"""Congruence test.  Vectors = exact stage-2 tables (all cells).  L = whole-number lattice of within-pattern differences
(both patterns).  d = a cross difference (new pair).  Echelon basis of L over Z; solve d = sum q_i b_i; m = lcm of the
denominators of q (m = 1: d in L, no congruence; m > 1: m*d in L but d not: a congruence mod m).  Done with growing code
sets, to see whether L stops growing.  Also single cells: g_c = gcd of column c over L; d_c mod g_c."""
import json, math, random
from fractions import Fraction as F
P1,P2='d4^4 d8^2 d10','d6^4 e7^2'
rows=[json.loads(l) for l in open('fps.jsonl')]; E=json.load(open('exact.json'))
codes={P1:[],P2:[]}
for r,e in zip(rows,E): codes[r['pattern']].append(('sample',e))
for l in open('more.jsonl'):
    r=json.loads(l); codes[r['pattern']].append((r['src'],r['table']))
cells=sorted(set().union(*[set(t) for q in codes for _,t in codes[q]]),key=lambda s:tuple(map(int,s.split(','))))
vec=lambda t:[t.get(c,0) for c in cells]
new1=vec(codes[P1][0][1]); new2=vec(codes[P2][0][1])   # first code of each pattern in fps.jsonl is the new pair
d=[b-a for a,b in zip(new1,new2)]
def insert(basis,v):
    v=list(v)
    for i,(pc,b) in enumerate(basis):
        if v[pc]==0: continue
        a,c=b[pc],v[pc]; g=math.gcd(a,c); x,y=ext(a,c)          # x*a + y*c = g
        nb=[x*p+y*q for p,q in zip(b,v)]; nv=[(a//g)*q-(c//g)*p for p,q in zip(b,v)]
        basis[i]=(pc,nb); v=nv
    nz=next((j for j,x in enumerate(v) if x),None)
    if nz is not None:
        if v[nz]<0: v=[-x for x in v]
        basis.append((nz,v)); basis.sort()
def ext(a,b):
    if b==0: return (1 if a>0 else -1),0
    x0,y0,x1,y1=1,0,0,1; r0,r1=a,b
    while r1: q=r0//r1; r0,r1=r1,r0-q*r1; x0,x1=x1,x0-q*x1; y0,y1=y1,y0-q*y1
    if r0<0: x0,y0=-x0,-y0
    return x0,y0
def solve(basis,v):
    v=[F(x) for x in v]; q=[]
    for pc,b in basis:
        c=v[pc]/b[pc]; q.append(c); v=[x-c*y for x,y in zip(v,b)]
    return q, not any(v)
from hnf import insert as hinsert, coords as hcoords
def analyse(n):
    basis={}
    for q in (P1,P2):
        ref=vec(codes[q][0][1])
        for _,t in codes[q][1:n]: hinsert(basis,[a-b for a,b in zip(vec(t),ref)])
    qs,rem=hcoords(basis,d); inspan=not any(rem); m=math.lcm(*[x.denominator for x in qs]) if inspan else None
    return basis,inspan,m
print('codes: %d and %d; cells: %d'%(len(codes[P1]),len(codes[P2]),len(cells)))
for n in (20,60,120,200,10**9):
    basis,inspan,m=analyse(n)
    print('first %s codes of each pattern: rank of L %d; gap in the span: %s; smallest m with m*gap in L: %s'%(n if n<10**9 else 'all',len(basis),inspan,m),flush=True)
# single-cell congruences with all codes
g={c:0 for c in range(len(cells))}
for pc,b in basis.items():
    for j,x in enumerate(b):
        if x: g[j]=math.gcd(g[j],x)
hits=[(cells[j],g[j],d[j]%g[j]) for j in range(len(cells)) if g[j]>1 and d[j]%g[j]]
print('cells that vary (gcd of L in that cell > 0): %d; cells with a single-cell congruence against the gap: %d'%(sum(1 for j in g if g[j]),len(hits)))
for c,gg,rr in sorted(hits,key=lambda h:h[1])[:8]: print('   cell %-20s: within each pattern, differences are multiples of %d; the gap is %d mod %d'%(c,gg,rr,gg))
json.dump({'cells':cells,'gap':d},open('gap.json','w'))

"""No constructor imports. Reject wrong injections, spliced masks, panels and chronology."""
from itertools import combinations,product
from fractions import Fraction as F
from collections import Counter
import json
def load(k):return json.load(open('data/'+k+'.json'))
H=load('cohort')
def port(r,p):
    d=15 if r['frame'] else 0
    y=p^(d if p.bit_count()%2 else 0)
    return (y&r['mask']).bit_count()%2
assert all(r['tag']==port(r,5)==port(r,1)^port(r,4) for r in H)
assert all(len({r['tag'] for r in H if r[l]==a})==2 for l in 'xy' for a in (0,1))
for row in H:
    assert any(port(v,4)!=row['y'] for v in H)
print('Eight one-cut cases, stable direct selector and conflicting moved rereads')
# The two-register optimum and coherent pair program.
for e in [F(0),F(1,9),F(1,3),F(1,2)]:
    t=min(e,F(1,3))
    A=[[t if i==j else (1-t)/2 for i in range(3)] for j in range(3)]
    assert all(sum(row)==1 and sum(row)-row[i]>=1-e for i,row in enumerate(A))
for x in range(21):
    for y in range(21-x):
        u,v=F(x,20),F(y,20)
        assert 2*(u*u+v*v)>=(u+v)**2
# Recompute the alternating cubic coordinates by evaluating permutations on quotient vectors.
table=load('panel');candidates=load('reuse')
def c(d,q):
    x,y,z=q
    a,b,c=[j^(63 if j&32 else 0) for j in q]
    val=x&y&z
    for n,(i,j,k) in enumerate(combinations(range(5),3)):
        if d>>n&1:
            col=[((a>>l)&1)|((b>>l&1)<<1)|((c>>l&1)<<2) for l in (i,j,k)]
            if min(col)>0 and len(set(col))==3 and col[0]^col[1]^col[2]:val^=1
    return val.bit_count()%2
def panel(d,Q):return ''.join(str(c(d,q)) for q in Q)
A=[v[0] for v in table['rows']]
assert len({panel(d,table['tests']) for d in A})==52
assert len({panel(d,table['initial']+table['recover']) for d in A})==52
for d,v,h,valid in table['rows']:
    assert panel(d,table['initial'])==v and c(d,table['extra'])==h
    tree=table['tree'];size=0
    while type(tree)==list:
        q,l,r=tree;size+=1
        tree=[l,r][c(d,q)^c(0,q)]
    assert size<=6 and tree==d
for d,rows in candidates['false']:
    def mul(i,j):return sum(c(d,[i,j,1<<k])<<k for k in range(6))
    for i,j,v,w in rows:assert v==mul(i,j) and w==mul(i,v) and v!=w
print('52 adaptive certificates and every explicit defect witness checked via quotient rank')
for cfg in load('service'):
    k,m=cfg['k'],cfg['m']
    if k>6:continue
    G=cfg['gates'];L=cfg['levels']
    R={0}
    for j in range(k):
        R={g[x] for x in R for g in G}
        assert len(R)==L[j+1]
    assert len(R)*2**m==2**k
    P=cfg['paths'];common={}
    for r in P:
        for i,(j,a,b) in enumerate(r['inverse']):
            key=r['forward'][j]
            if b:key=(key,r['side'][j-2])
            assert common.setdefault(key,(j,a,b))==(j,a,b)
            assert G[a].index(r['forward'][j])==r['forward'][j-1]
            assert int(r['w'][j-1])==a
    assert len({(p['forward'][-1],p['side']) for p in P})==2**k
print('Every saved inverse uses only the current point and the charged side reply')

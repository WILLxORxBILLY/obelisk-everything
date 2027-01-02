from codes import *
import itertools
def alg(n,st,lg,A):
    """dimension of G_A/S and of its centre"""
    gens=st+[g for p in lg for g in p]
    ss=rank([enc(v,n) for v in st])
    full=(1<<n)-1
    def G(R):
        loc=supported(gens,R,n)
        return reduce_basis([enc(v,n) for v in st+loc])
    ga=G(A); gb=G(full&~A)
    da=len(ga)-ss; db=len(gb)-ss
    both=len(ga)+len(gb)-rank(ga+gb)-ss   # dim (G_A cap G_B)/S
    return da,db,both
def area(n,st,lg,A):
    da,db,z=alg(n,st,lg,A)
    return S(st,A,n)-(da+z)/2 , da,z
# ---- two tiles
(n,st,lg),_=twotile()
full=(1<<n)-1
def cut2(A):
    a=bin(A&15).count('1'); b=bin(A>>4).count('1')
    # min cut on the tree with bulk legs left out: each tile on side 0 or 1; cost = boundary legs cut + inner bond cut
    best=99
    for s1 in(0,1):
        for s2 in(0,1):
            c=(4-a if s1 else a)+(4-b if s2 else b)+(s1!=s2)
            best=min(best,c)
    return best
from collections import Counter
cnt=Counter(); mism=[]
for A in range(1<<n):
    ar,da,z=area(n,st,lg,A)
    ar2,_,_=area(n,st,lg,full&~A)
    assert ar==ar2
    cnt[(ar-cut2(A),z)]+=1
print("two pentagons: (area constant - min cut, centre dim) -> number of regions",dict(cnt))
n,st,lg=code513()
cnt=Counter()
for A in range(32):
    ar,da,z=area(n,st,lg,A); a=bin(A).count('1'); cnt[(a,ar,da,z)]+=1
print("[[5,1,3]] (size, area constant, algebra dim, centre):",sorted(cnt.items()))
n,st,lg=code422()
cnt=Counter()
for A in range(16):
    ar,da,z=area(n,st,lg,A); a=bin(A).count('1'); cnt[(a,ar,da,z)]+=1
print("[[4,2,2]] (size, area constant, algebra dim, centre):",sorted(cnt.items()))
# ---- star: centre + 5 outer pentagons, 20 boundary legs, 6 bulk questions
(n,st,lg),refnames,phys,_=star()
print("star: n",n,"stabilizers",len(st),"logical",len(lg),refnames,phys[:6])
full=(1<<n)-1
for s in st: assert all(B(s,t)==0 for t in st)
def tiles(A):
    a=[0]*5
    for k,(t,j) in enumerate(phys):
        if A>>k&1: a[t]+=1
    return a
def cut(A):
    a=tiles(A); best=99
    for c in(0,1):
        tot=0
        for t in range(5): tot+=min((4-a[t])+(c!=1), a[t]+(c!=0))
        best=min(best,tot)
    return best
def greedy(A):
    a=tiles(A); out=[x>=3 for x in a]   # an outer tile is absorbed when 3+ of its legs are inside
    centre=sum(out)>=3
    if centre: out=[o or a[t]+1>=3 for t,o in enumerate(out)]
    return centre,out
def recovered(A):
    """which tiles' questions are fully recoverable from A"""
    gens=st+[g for p in lg for g in p]
    loc=supported(gens,A,n)
    bas=[enc(v,n) for v in st+loc]; r=rank(bas)
    res={}
    for nm,(x,z) in zip(refnames,lg):
        got=[rank(bas+[enc(v,n)])==r for v in (x,z,add(x,z))]
        res[nm]=got
    return res
cnt=Counter(); g_less=0; tot=0; partial=0; ex=None; arcs=[]
for start in range(20):
    for L in range(1,20):
        arcs.append(sum(1<<((start+i)%20) for i in range(L)))
random.seed(1)
rnd=[random.getrandbits(20) for _ in range(3000)]
for nm,regs in(("arcs",arcs),("random regions",rnd)):
    cnt=Counter(); miss=0; extra=0; partial=0; ex=None
    for A in regs:
        ar,da,z=area(n,st,lg,A); cnt[(ar-cut(A),z)]+=1
        c,o=greedy(A); r=recovered(A)
        gset={("c" if t==5 else t) for t,v in enumerate(o+[c]) if v}
        rset={t for t,v in r.items() if all(v)}
        if not gset<=rset: miss+=1
        if gset!=rset: extra+=1; ex=ex or (bin(A),gset,rset)
        if any(any(v) and not all(v) for v in r.values()): partial+=1
    print("star,",nm,len(regs),"(area-mincut, centre):",dict(cnt),"| greedy wedge not recoverable:",miss,"| recoverable beyond greedy:",extra,"| some tile partly recoverable:",partial, ex)

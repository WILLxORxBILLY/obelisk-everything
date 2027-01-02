from codes import *
import itertools
from collections import Counter
def lagr(n):
    """all label groups of pure stabilizer states on n cells (maximal silent sets)"""
    allv=[(x,z) for x in range(1<<n) for z in range(1<<n) if x|z]
    cur={frozenset([(0,0)])}
    for _ in range(n):
        nxt=set()
        for L in cur:
            for v in allv:
                if v in L: continue
                if all(B(v,w)==0 for w in L): nxt.add(L|frozenset(add(v,w) for w in L))
        cur=nxt
    return cur
def basis(L,n): return [dec(b,n) for b in reduce_basis([enc(v,n) for v in L if v!=(0,0)])]
# one, two, three cells
for n in (1,2,3):
    Ls=lagr(n); print("cells",n,"label groups",len(Ls),"signed states",len(Ls)<<n)
    if n==2:
        c=Counter(S(basis(L,2),1,2) for L in Ls); print("  two cells: entropy across the cut -> signed states",{k:v*4 for k,v in c.items()})
# cut words' B-rank = 2*S ; toy-theory Shannon entropy = |A|+S
def brank(vs):
    return rank([sum(B(a,b)<<j for j,b in enumerate(vs)) for a in vs])
bad=0;tot=0
for n in(2,3):
    for L in lagr(n):
        bs=basis(L,n)
        for A in range(1<<n):
            cut=[(g[0]&A,g[1]&A) for g in bs]; tot+=1
            if brank(cut)!=2*S(bs,A,n): bad+=1
print("B-rank of the cut words = 2*S(A): cases",tot,"failures",bad)
# toy theory: ontic states (F2^2)^n ; known questions = L; count of marginal ontic states on A = 2^(2|A|-dim L_A)
import math
bad=0;tot=0
for n in(2,3):
    pts=[(x,z) for x in range(1<<n) for z in range(1<<n)]
    for L in lagr(n):
        bs=basis(L,n); sup=[p for p in pts if all(B(p,g)==0 for g in bs)]
        for A in range(1<<n):
            m=Counter((p[0]&A,p[1]&A) for p in sup)
            H=-sum(c/len(sup)*math.log2(c/len(sup)) for c in m.values()); tot+=1
            if abs(H-(bin(A).count("1")+S(bs,A,n)))>1e-9: bad+=1
print("toy theory: Shannon entropy of hidden point on A = |A| + S(A): cases",tot,"failures",bad)
# MMI on four cells
Ls=lagr(4); viol=0; types=Counter()
for L in Ls:
    bs=basis(L,4); s=lambda A:S(bs,A,4)
    I3=s(1)+s(2)+s(4)-s(3)-s(5)-s(6)+s(7)
    types[I3]+=1
print("four cells: label groups",len(Ls),"I3 = I(A:B)+I(A:C)-I(A:BC) ->",dict(types))
ghz=[word("XXXX"),word("ZZII"),word("IZZI"),word("IIZZ")]
s=lambda A:S(ghz,A,4); print("GHZ on four cells: S1,S2,S3",s(1),s(3),s(7),"I3",s(1)+s(2)+s(4)-s(3)-s(5)-s(6)+s(7))

import sys; sys.path.insert(0,'../checks')
from area import *
import codes as C, random
from collections import Counter
(n,st,lg),_=C.twotile()
S=[C.show(s,n) for s in st]
V0=word_code(n,S); assert V0.shape[1]==4
seed=int(sys.argv[1]); rnd=random.Random(seed)
cuts22=[A for A in itertools.combinations(range(8),4) if 0 in A and sum(1 for i in A if i<4)==2]
gens=st+[g for p in lg for g in p]; full=255
def central(A):
    m=sum(1<<i for i in A)
    la=C.supported(gens,m,n); lb=C.supported(gens,full&~m,n)
    ss=[C.enc(v,n) for v in st]; out=[]
    for va in C.span(la):
        for vb in C.span(lb):
            d=C.add(va,vb)
            if C.rank(ss+[C.enc(d,n)])==len(ss) and C.rank(ss+[C.enc(va,n)])>len(ss): out.append((va,vb))
    return out
def B(a,b): return C.B(a,b)
res=Counter(); vals=Counter(); per=[]; import time; T0=time.time()
allA=[A for k in range(1,5) for A in itertools.combinations(range(8),k) if k<4 or 0 in A]
while time.time()-T0<40:
    A=rnd.choice(cuts22); zs=central(A); za,zb=rnd.choice(zs)
    m=sum(1<<i for i in A)
    b=(rnd.getrandbits(8),rnd.getrandbits(8))
    if B(b,za) or B(b,zb) or not any(B(b,s) for s in st): continue
    if not(C.supp(b)&m and C.supp(b)&~m&full): continue
    a=C.add(b,za)
    U=pool(2,1,C.show(a,n))@pool(2,1,C.show(b,n)); V,_=np.linalg.qr(U@V0)
    r=analyse(V,A,n); nc=nonconstant(r); res[nc]+=1
    if nc: vals[tuple(sorted(round(x[2],4) for x in r["blocks"]))]+=1; assert r["harlow_err"]<1e-6
    if nc and len(per)<3:
        c=Counter()
        for A2 in allA: c[nonconstant(analyse(V,A2,n,check=False))]+=1
        per.append((A,C.show(b,n),C.show(a,n),dict(c)))
print("two pentagons, two (2,1) pools aimed at a shared question of a 2+2 cut:",dict(res)); print("  area by block:",dict(vals))
print("  same code on all 127 cuts (True=not constant, None=no two-sided recovery):"); [print("   ",p) for p in per]
c=Counter()
for A2 in allA: c[nonconstant(analyse(V0,A2,n,check=False))]+=1
print("  before the pools, all cuts:",dict(c))

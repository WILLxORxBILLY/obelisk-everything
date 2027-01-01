"""Classify every six-letter prescription up to scalar correction."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from force import *
n=6
F,S,R,V=check(n)
I={f:i for i,f in enumerate(F)}
T=list(C(range(1,n),2))
checks=[]
for e in T:
    f=sorted(set(range(1,n))-set(e))
    checks.append(sum(1<<I[g]for g in torus(e,tuple(f[:2]),0,f[-1])))
checks.append(sum(1<<i for i,(a,b)in enumerate(F)if 5 not in a+b))
assert rank(checks)==len(F)-rank(V)==10
def word(w):return sum(dot(w,h)<<i for i,h in enumerate(checks))
# Every exterior product of two functionals in rooted triangle coordinates.
A=[sum(1<<j for j,f in enumerate(T)if not set(f)&set(e))for e in T]
W=[sum(dot(w,h)<<j for j,h in enumerate(A))for w in range(1024)]
sol={0:(0,0)}
for x in range(1,1024):
    for y in range(x+1,1024):
        s=(x&W[y])^(y&W[x])
        if s not in sol:sol[s]=(x,y)
print("Torus rank",rank(checks[:-1]),"syndromes with ≤1 pair",len(sol))
assert len(sol)==512
# The missing coordinate is filled with a swap label, all other discrepancies by scalar sides.
def move(a,d,j,p,rev):
    i,k=a
    x,y=(d[0],d[1]) if i<j<k else (0,0)
    if i:
        t=T.index(a)
        x^=L[0]>>t&1;y^=L[1]>>t&1
    z,s=p
    return z^x,s^(y&(z^(x if rev else 0)))
def loop(a,b,d,p,K=None):
    for j,(c,t) in enumerate([(a,b[0]),(b,a[1]),(a,b[1]),(b,a[0])]):
        p=move(c,d,t,p,j>=2)
        if K:p=p[0],p[1]^K[S.index((c,t))]
    return p
def central(d):
    return sum(loop(a,b,d,(0,0))[1]<<i for i,(a,b)in enumerate(F))
cols=[word(1<<i)for i in range(len(F))]
P=elimination(cols)
_,_,panel,_=lookup(n)
total=0;count=Counter()
for syn in range(2048):
    if (syn&1023) not in sol:continue
    L=sol[syn&1023]
    target=decompose(P,syn)
    assert word(target)==syn
    d=next(d for d in product(range(2),repeat=2) if word(central(d))==syn)
    t=target^central(d)
    K=compile_seal(n,{f:t>>I[f]&1 for f in panel})
    for i,(a,b)in enumerate(F):
        for p in product(range(2),repeat=2):
            assert loop(a,b,d,p,K)==(p[0],p[1]^(target>>i&1))
            total+=1
    count[int(bool(syn))]+=1
print("Minimum extra bits and class counts",sorted(count.items()))
print("Signed input returns",total)
# Counts of alternating matrices of rank 2b.
for n in range(6,14):
    m=math.comb(n-1,2);r=len(faces(n))-dimension(n)-1
    total=1
    for b in range(1,m//2+1):
        before=total
        size=math.prod((1<<m)-(1<<j)for j in range(2*b))
        sp=(1<<(b*b))*math.prod((1<<(2*j))-1 for j in range(1,b+1))
        assert size%sp==0
        total+=size//sp
        if total>=1<<r:break
    assert before<1<<r<=total
    print(n,m,r,b,m//2,before)

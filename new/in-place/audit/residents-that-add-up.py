# residents that add up: a, b and c = a + b, all other to each other. A lap can close in three hits.
import itertools
J=[22,41,73,134,97,146,148,104]; n=8; par=lambda x:x.bit_count()&1
B=lambda x,y: sum(par(J[i]&y) for i in range(n) if x>>i&1)&1
def c(p,q):
    s=0
    for i in range(n):
        if p>>i&1:
            for j in range(i):
                if q>>j&1: s^=B(1<<i,1<<j)
            if q>>i&1: s^=1
    return s
found={}
for a,b in itertools.combinations([1<<i for i in range(n)],2):
    if not B(a,b): continue
    R=(a,b,a^b)
    for x in range(1,256):
        for L in (2,3,4,5):
            for w in itertools.product(R,repeat=L):
                if any(w[i]==w[i+1] for i in range(L-1)) or w[0]==w[-1]: continue
                y,s=x,0
                for h in w:
                    if not B(h,y): break
                    s^=c(y,h); y^=h
                else:
                    if y==x: found.setdefault((L,s),(x,w))
    break
print({k:found[k] for k in sorted(found)})

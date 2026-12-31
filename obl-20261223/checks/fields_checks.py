# Agent-written, 2026-12-30. Checks for Fields.lean (the two fields for any number of pairs). Own code, no libraries.
# Tables over n wires (Law.lean's words): a charge (swap bits, mark bits) flips the bits where it swaps, then turns the sign
# by the bits where it marks. End i: wire i//2; exterior (Z on earlier wires, X on its wire) if i even, interior (J) if odd.
import random, itertools
random.seed(30)
def act(u,f,n):
    sw,mk=u; g={}
    for k in f:
        s=tuple(k[i]^(sw>>i&1) for i in range(n)); sign=(-1)**sum(s[i]&(mk>>i&1) for i in range(n)); g[k]=sign*f[s]
    return g
def end(i):
    w=i//2; return (1<<w, ((1<<w)-1)|((i%2)<<w))
ok=True
for n in range(1,5):
    for _ in range(40):
        a=[random.randint(-4,4) for _ in range(2*n)]
        f={k:random.randint(-5,5) for k in itertools.product((0,1),repeat=n)}
        T=lambda g:{k:sum(a[i]*act(end(i),g,n)[k] for i in range(2*n)) for k in g}
        lam=sum(a[i]*a[i]*(-1 if i%2 else 1) for i in range(2*n))
        ok&=T(T(f))=={k:lam*v for k,v in f.items()}
print('1 to 4 pairs: a combination of the ends squares to (exterior amounts squared) - (interior amounts squared):',ok)
# One pair (OnePair in Fields.lean): count the ports of x X + z Z + e E, directions (u, v) up to size, for amounts -4 to 4.
# Expected: 2 when x²+z²-e² = k² > 0, 1 when it is 0 and the element is not nothing, 0 when it is not a whole square.
from math import gcd, isqrt
def ports(x,z,e):
    seen=set()
    for u in range(-24,25):
        for v in range(-24,25):
            if (u,v)==(0,0) or gcd(abs(u),abs(v))!=1: continue
            if (x+e)*u*u-2*z*u*v-(x-e)*v*v==0: seen.add((u,v) if (u,v)>(0,0) else (-u,-v))
    return len(seen)
okp=True
for x in range(-4,5):
    for z in range(-4,5):
        for e in range(-4,5):
            if (x,z,e)==(0,0,0): continue
            D=x*x+z*z-e*e; sq=D>=0 and isqrt(D)**2==D
            okp&=ports(x,z,e)==(2 if sq and D>0 else 1 if D==0 else 0)
print('one pair: two ports with a whole root above zero, one at zero, none otherwise, for amounts -4 to 4:',okp)

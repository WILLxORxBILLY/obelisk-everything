"""Words and ports, for two who share a start (CHAIN step 442). Agent-written, Jan 2, 2027. Proofs: Between.lean. Whole numbers and fractions only.
1. Words: three readable words X, Z and XZ on each side, each with each sign, and every set of facts for the two pairs. The largest S.
2. Ports: counts of squared brackets (step 78), next to the trace rule on the shared start, for all whole-number ports up to 6. Do they agree?
3. Ports with numbers up to n: the largest S, squared. Nothing may pass 8."""
import itertools
from fractions import Fraction as F
from math import gcd
def other(q,w): return (q[0]*w[1]-q[1]*w[0])**2
def size(q): return q[0]**2+q[1]**2
def lean(q,w): return F(size(q)*size(w)-2*other(q,w),size(q)*size(w))
def ports(n): return [(u,v) for u in range(0,n+1) for v in range(-n,n+1) if gcd(u,abs(v))==1 and (u>0 or v==1)]
# words on two pairs, as (x, z) in bits; om: other or silent; sign of a product by matrices of whole numbers
I=((1,0),(0,1)); X=((0,1),(1,0)); Z=((1,0),(0,-1)); Y=((0,1),(-1,0))
def kron(a,b): return tuple(tuple(a[i][j]*b[k][l] for j in range(2) for l in range(2)) for i in range(2) for k in range(2))
def mul(a,b): return tuple(tuple(sum(a[i][k]*b[k][j] for k in range(len(b))) for j in range(len(b))) for i in range(len(a)))
def neg(a): return tuple(tuple(-x for x in r) for r in a)
one=kron(I,I); words=[kron(a,b) for a in (I,X,Z,Y) for b in (I,X,Z,Y)]; plus=[w for w in words if w!=one and mul(w,w)==one]; signed=plus+[neg(w) for w in plus]
def closed(g):
    S={one}|set(g)
    while True:
        N={mul(a,b) for a in S for b in S}
        if N==S: return S
        S=N
        if neg(one) in S: return None
facts={frozenset([one])}
for a,b in itertools.product(signed,repeat=2):
    c=closed([a,b])
    if c: facts.add(frozenset(c))
read=lambda K,w: 1 if w in K else -1 if neg(w) in K else 0
L=[kron(s,I) for a in (X,Z) for s in (a,neg(a))]; R=[kron(I,s) for a in (X,Z) for s in (a,neg(a))]
best=max(read(K,mul(a,b))+read(K,mul(a,d))+read(K,mul(c,b))-read(K,mul(c,d)) for K in facts for a in L for c in L for b in R for d in R)
print('words: sets of facts',len(facts),'; largest S',best)
def trace(q,w): # both plus or both minus, less the rest, on the shared start (1,0,0,1): how far each joint answer reaches, squared
    J=lambda p:(-p[1],p[0]); amp=lambda p,r:F((p[0]*r[0]+p[1]*r[1])**2,2*size(p)*size(r)); return amp(q,w)+amp(J(q),J(w))-amp(q,J(w))-amp(J(q),w)
P=ports(6); print('ports up to 6:',len(P),'; pairs',len(P)**2,'; counts and the trace rule differ in',sum(lean(q,w)!=trace(q,w) for q in P for w in P))
print('the four ports of the proof: S =',lean((1,0),(3,1))+lean((1,0),(3,-1))+lean((1,1),(3,1))-lean((1,1),(3,-1)))
for n in (1,2,3,5,12):
    P=ports(n); T={(q,w):lean(q,w) for q in P for w in P}; a=(1,0); m=max(max(T[a,b]+T[c,b] for b in P)+max(T[a,d]-T[c,d] for d in P) for c in P)
    print('numbers up to',n,': ports',len(P),'; largest S with one port at (1, 0)',m,'=',round(float(m),4),'; S squared at most 8:',m*m<=8)

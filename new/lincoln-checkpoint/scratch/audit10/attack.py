# Own attack on S1, S3, S4, the O inequality and settling: families not in exact.py, exact integers; then log-space for astronomically lopsided shares.
import random, itertools, sys, math
from fractions import Fraction as F
import numpy as np
from start_kept import meanings, together
rnd=random.Random(11)
def fams():
    for d in (7,8,9,10,11): yield 'edges on %d marks'%d,[(1<<i)|(1<<j) for i,j in itertools.combinations(range(d),2)],(lambda u,v:bin(u&v).count('1')&1)
    def sy(k): return lambda u,v: (bin((u&((1<<k)-1))&(v>>k)).count('1')+bin((v&((1<<k)-1))&(u>>k)).count('1'))&1
    for k in (3,4):
        B=sy(k); q0=lambda u,k=k: bin((u&((1<<k)-1))&(u>>k)).count('1')&1
        q1=lambda u,k=k: (q0(u)+(u&1)+(u>>k&1))&1
        yield 'full rank %d'%(2*k),list(range(1,1<<2*k)),B
        yield 'quadratic + rank %d'%(2*k),[u for u in range(1,1<<2*k) if q0(u)],B
        yield 'quadratic - rank %d'%(2*k),[u for u in range(1,1<<2*k) if q1(u)],B
bad=dict(s1=0,s3=0,s4=0,o=0,co=0,h=0); n=0
for name,S,B in fams():
    N=len(S); P={w:[(u,w^u) for u in S if B(u,w)] for w in S}; D={len(P[w]) for w in S}
    closed=all((a^b) in P for w in S for a,b in P[w]); assert closed and len(D)==1; D=D.pop()
    # my lemma: any v that some member is other to, is other to at least D/2+1 members
    for v in range(1,max(S)*2 if N<70 else max(S)+1):
        h=sum(B(u,v) for u in S); bad['h']+=0<h<D//2+1
    made=lambda x:{w:sum(x[u]*x[v] for u,v in P[w]) for w in S}
    for rep in range(12 if N<60 else 4):
        kind=rep%3
        x={w:(rnd.choice((1,2,3)) if kind==0 else 10**rnd.randint(0,40) if kind==1 else (10**60 if rnd.random()<.05 else 1)) for w in S}
        y=[x]; 
        for _ in range(3): y.append(made(y[-1]))
        for s in rnd.sample(S,min(N,8)):
            O=[w for w in S if B(w,s)]; R=[max(F(z[w],z[w^s]) for w in O) for z in y]; n+=1
            bad['s1']+=any(b>a for a,b in zip(R,R[1:])); 
            if R[0]>1:
                bad['s3']+=R[3]>=R[0]; r=R[0]
                for w in O:
                    lhs=y[1][w]+2*r*x[s]*x[w]; rhs=r*y[1][w^s]+2*x[s]*x[w^s]; bad['o']+=lhs>rhs
                    if F(x[w],x[w^s])==r: bad['s4']+=not x[w^s]*y[1][w]<x[w]*y[1][w^s]; bad['o']+= F(y[1][w],x[w])-F(y[1][w^s],x[w^s])>-2*x[s]*(r-1/r)
    print(name,'members',N,'D',D,'failures so far',bad,flush=True)
print('ratios checked',n)

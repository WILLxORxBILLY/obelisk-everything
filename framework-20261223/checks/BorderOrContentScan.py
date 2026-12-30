"""Step 194, second road. 1. An endless row, all things at most n deep, counted by the rule of step 156: A(d) = S(d) + 2 x sum of A(e) A(d - e), d not 0 (checked against all things built one by one).
How even is the number of things with ends d apart; and how much of everything is other to a stretch of L places, for each thing at a place. 2. A closed row of 8 places: in the end all pairs of places are joined
alike (step 162), and C goes as (places in) x (places out). 3. The same stretches by size, no size favoured (steps 158, 164). Needs numpy. Agent-written, Dec 30, 2026."""
import numpy as np
from math import pi,sqrt,log
def one_by_one(n,B):      # things on a row long enough: count by ends from the place 0
    from collections import Counter
    R=2**B+1; T=[(i,i+1) for i in range(-R,R)]; done=set()
    for _ in range(B):
        by={}
        for i,(p,q) in enumerate(T): by.setdefault(p,[]).append(i); by.setdefault(q,[]).append(i)
        for i,j in [(i,j) for l in by.values() for i in l for j in l if len(set(T[i])&set(T[j]))==1 and (i,j) not in done]: done.add((i,j)); T.append(tuple(sorted(set(T[i])^set(T[j]))))
    c=Counter(q for p,q in T if p==0); return [c[d] for d in range(1,2**B+1)]
def by_depth(n,size):      # shares, to keep numbers small; index d mod size
    a=np.zeros(size); a[1]=a[-1]=1.0; s=a.copy(); L=0.0      # a x exp(L) are the numbers
    for _ in range(n):
        b=2*np.fft.irfft(np.fft.rfft(a)**2,size)+s*np.exp(-2*L); b[0]=0; m=b.max(); a=np.maximum(b/m,0); L=2*L+log(m)
    return a,L
for B in (1,2): a,L=by_depth(B,64); assert [round(a[d]*np.exp(L)) for d in range(1,2**B+1)]==one_by_one(0,B)
print('the rule gives the same as all things built one by one, 1 and 2 deep:',one_by_one(0,1),one_by_one(0,2))
Ls=(1,4,16,64,256,1024)
for n in (4,6,8,10,12,14):
    a,_=by_depth(n,2**17); d=np.arange(len(a)); d=np.minimum(d,len(a)-d); t=a.sum(); spread=sqrt((a*d*d).sum()/t)
    C=[float((a*np.minimum(d,L)).sum()/t) for L in Ls]
    print('depth %2d: typical length %7.1f. Things with ends 8 apart for each with ends 1 apart: %.4f. C for each thing at a place, stretch of'%(n,spread,a[8]/a[1]),dict(zip(Ls,[round(c,2) for c in C])),'| border alone would be %.1f'%float((a*d).sum()/t))
N=8; A=np.array([[1. if (p-q)%N in (1,N-1) else 0. for q in range(N)] for p in range(N)]); st=A.copy(); L=0.
for _ in range(60):
    B=2*A@A+st*np.exp(-2*L); np.fill_diagonal(B,0); m=B.max(); A=B/m; L=2*L+log(m)
print('closed row of 8 places, 60 deep: least and greatest number of things for a pair of places, as shares: %.6f, %.6f'%(A[~np.eye(N,dtype=bool)].min(),A.max()),'| C for 1 to 7 places, over C for 1:',[round(float(A[:k,k:].sum()/A[:1,1:].sum()),4) for k in range(1,8)],'| k(8 - k)/7:',[round(k*(8-k)/7,4) for k in range(1,8)])
P=lambda k:1/(4*(4*k*k-1)); print('by size, no size favoured: C for each thing at a place, same stretches:',{L:round(sum(2*P(k)*min(k,L) for k in range(1,200001))/.25+4*2*L/(8*400001),2) for L in Ls})

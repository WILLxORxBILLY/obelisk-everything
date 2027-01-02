"""Rough odds of an exact match for a random cross pair.  In the 10 cells: L' = L restricted to the 10 cells (a full lattice
in 10 dimensions; spacing = |det| of its basis).  Cross gaps (code of the second pattern minus code of the first) are fitted
by a normal law N(mu, S1 + S2).  Chance that one random cross pair is exactly equal ~ det(L') * density of that law at 0.
A rough estimate only: the law of the codes is not normal and the sample is small."""
import json, math, numpy as np
from fractions import Fraction as F
import cong
TEN=json.load(open('ten.json'))['piv']; idx=[cong.cells.index(c) for c in TEN]
basis,inspan,m=cong.analyse(10**9)
Bm=[[F(b[j]) for j in idx] for _,b in basis.items()]
def det(M):
    M=[r[:] for r in M]; n=len(M); dt=F(1)
    for c in range(n):
        p=next((r for r in range(c,n) if M[r][c]),None)
        if p is None: return F(0)
        if p!=c: M[c],M[p]=M[p],M[c]; dt=-dt
        dt*=M[c][c]
        for r in range(c+1,n):
            f=M[r][c]/M[c][c]; M[r]=[x-f*y for x,y in zip(M[r],M[c])]
    return dt
D=abs(det(Bm)); print('lattice in the 10 cells: spacing (|det|) = %.4g'%float(D))
P1,P2=cong.P1,cong.P2
X={q:np.array([[t.get(c,0) for c in TEN] for _,t in cong.codes[q]],dtype=np.float64) for q in (P1,P2)}
mu=X[P2].mean(0)-X[P1].mean(0); S=np.cov(X[P1].T)+np.cov(X[P2].T)
sign,logdet=np.linalg.slogdet(S); quad=float(mu@np.linalg.solve(S,mu))
logdens=-0.5*quad-0.5*logdet-5*math.log(2*math.pi)
logP=(math.log(float(D))+logdens)/math.log(10)
print('log10 of the chance that one random cross pair matches: %.1f  (Mahalanobis distance between the pattern means: %.2f)'%(logP,math.sqrt(quad)))
print('so about 10^%.1f codes of each pattern would give one expected match'%(-logP/2))

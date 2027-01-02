# D6 step 1: least share at every round end and at quarter points inside rounds, oldest first, exact whole numbers (counts only)
from fractions import Fraction as F
def chain(n): return lambda u,v:sum((u>>i&1)&(v>>j&1) for i in range(n) for j in range(n) if abs(i-j)==1)&1
def reach(st,B):
    S=set(st)
    while True:
        n={u^v for u in S for v in S if B(u,v)}-S
        if not n: return sorted(S)
        S|=n
def go(name,start,n,R):
    B=chain(n); S=reach(start,B); P={w:[(u,w^u) for u in S if B(u,w)] for w in S}
    x0={w:start.count(w) for w in S}; x=dict(x0); out=[]
    for r in range(R):
        x={w:x0[w]+sum(x[u]*x[v] for u,v in P[w]) for w in S}; N=sum(x.values())
        worst=max(float(F(x[w],x[w^s])) if x[w^s] else float('inf') for s in S for w in S if B(s,w))
        out.append((float('%.3g'%(min(x.values())/N if N<10**300 else float(F(min(x.values()),N)))),float('%.4g'%worst)))
    print(name,'(least share, worst ratio across any turn) after rounds 1..:',out)
go('one pair 30x,1y',[1]*30+[2],2,10)
go('ten 20,1,1,1',[1]*20+[2,4,8],4,9)
go('ten 1,1,1,1',[1,2,4,8],4,8)

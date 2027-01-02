# which results survive if a repeat DOES make a new item?  once: c' = c0 + P(c).  every performance counts: c' = c + P(c).
from fractions import Fraction as F
def P(c,B): 
    o={w:0 for w in c}
    for u in c:
        for v in c:
            if B(u,v): o[u^v]+=c[u]*c[v]
    return o
def chain(n): return lambda u,v:sum((u>>i&1)&(v>>j&1) for i in range(n) for j in range(n) if abs(i-j)==1)&1
def reach(s,B):
    S=set(s)
    while True:
        n={u^v for u in S for v in S if B(u,v)}-S
        if not n: return sorted(S)
        S|=n
def run(start,B,rep,rounds):
    S=reach(start,B); c0={w:start.get(w,0) for w in S}; c=dict(c0); out=[c]
    for _ in range(rounds):
        p=P(c,B); c={w:(c[w] if rep else c0[w])+p[w] for w in S}; out.append(c)
    return out
B=chain(2)
for rep in (False,True):
    r=run({1:1,2:1},B,rep,9); print('repeat is new' if rep else 'each once   ','one pair, first counts',[tuple(c.values()) for c in r[:4]],'| (x+y)/x by round',[round(float(F(c[3],c[1])),4) for c in r[1:]])
import itertools,random
print('more than 3 joined meanings: worst share ratio max/min after n rounds')
for k,st in ((3,{1:1,2:1,4:1}),(4,{1:1,2:1,4:1,8:1}),(4,{1:5,2:1,4:1,8:3})):
    B=chain(k)
    for rep in (False,True):
        r=run(st,B,rep,14); rat=[float(F(max(c.values()),min(c.values()))) for c in r if min(c.values())]
        nz=all(b<=a*(1+1e-12) for a,b in zip(rat,rat[1:]))
        print(k,st,'repeat is new' if rep else 'each once   ','meanings',len(r[0]),'ratio',[round(x,4) for x in rat[:3]],'...',round(rat[-1],6))

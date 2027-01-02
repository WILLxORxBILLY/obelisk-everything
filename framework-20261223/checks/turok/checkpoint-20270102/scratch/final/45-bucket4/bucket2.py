"""Bucket f = 2 for codes with blocks d4^4 d8^2 d10.
Classes with d10, d8, d8 of kind E0/E1 and any d4 parts: class = (e10, e8a, e8b, (d4 kinds x4, each 0..3), free set).
W = the code's classes in this space; F = those with all d4 parts 0.  A pair has f = 2 exactly when its two classes lie in
F + {0, x} for one d4 block D and one split pi (x has D-part pi, other d4 parts 0), and not both in F.
So  bucket2 = sum over (D, pi) of [ sum over g, h in W_(D,pi) of c(g, h) - sum over g, h in F of c(g, h) ].
Enumerates every possible W (contains the all-ones class; every nonzero class passes the weight tests) and checks bucket2
mod 16; also checks the model against real codes."""
import itertools, math, collections, json, sys
from functools import lru_cache
from bucket1 import dpoly, mul, admissible as admF
D4J={(0,0):{(0,0,0):1,(0,4,0):1,(4,0,0):1,(4,4,4):1},
     (0,1):{(0,2,0):2,(4,2,2):2},(1,0):{(2,0,0):2,(2,4,2):2},(1,1):{(2,2,2):2,(2,2,0):2}}
def d4pair(a,b):   # a, b in 0..3, same split or 0
    if a==0 and b==0: return D4J[(0,0)]
    if a==0: return D4J[(0,1)]
    if b==0: return D4J[(1,0)]
    assert a==b; return D4J[(1,1)]
@lru_cache(None)
def c(g,h):
    p=collections.Counter({(0,0,0):1})
    for i,k in enumerate((5,4,4)): p=mul(p,dpoly(k,g[i],h[i]))
    for a,b in zip(g[3],h[3]): p=mul(p,d4pair(a,b))
    sg,sh=g[4],h[4]; key=(bin(sg).count('1'),bin(sh).count('1'),bin(sg&sh).count('1'))
    return sum(v for (x,y,z),v in p.items() if (x+key[0],y+key[1],z+key[2])==(8,8,4))
def weights(g):
    poly=collections.Counter({0:1})
    def m1(p,q):
        o=collections.Counter()
        for a,u in p.items():
            for b,v in q.items(): o[a+b]+=u*v
        return o
    for k,par in ((5,g[0]),(4,g[1]),(4,g[2])): poly=m1(poly,{2*j:math.comb(k,j) for j in range(k+1) if j%2==par})
    for d in g[3]: poly=m1(poly,{0:1,4:1} if d==0 else {2:2})
    return {w+bin(g[4]).count('1'):n for w,n in poly.items()}
def admissible(g):
    ws=weights(g)
    if any(w%4 for w in ws): return False
    return g==(0,0,0,(0,0,0,0),0) or min(ws)>=8
def add(x,y):
    d4=tuple((a^b) for a,b in zip(x[3],y[3]))     # d4 kinds as Z2^2: 1=01, 2=10, 3=11
    return (x[0]^y[0],x[1]^y[1],x[2]^y[2],d4,x[4]^y[4])
ZERO=(0,0,0,(0,0,0,0),0); G1=(1,0,0,(0,0,0,0),63)
def bucket2(W):
    F=[g for g in W if g[3]==(0,0,0,0)]; base=sum(c(g,h) for g in F for h in F); tot=0
    for D in range(4):
        for pi in (1,2,3):
            V=[g for g in W if all(g[3][j]==0 for j in range(4) if j!=D) and g[3][D] in (0,pi)]
            if len(V)>len(F): tot+=sum(c(g,h) for g in V for h in V)-base
    return tot
if __name__=='__main__':
    vecs=[(a,b,cc,d4,s) for a in (0,1) for b in (0,1) for cc in (0,1) for d4 in itertools.product(range(4),repeat=4) for s in range(64)]
    adm=[v for v in vecs if admissible(v)]; admset=set(adm)
    print('classes in the space: %d; passing the weight tests: %d'%(len(vecs),len(adm)))
    seen=set(); res=collections.Counter(); totals=collections.Counter()
    def dfs(S,start):
        key=frozenset(S)
        if key in seen: return
        seen.add(key); b=bucket2(S); res[b%16]+=1; totals[b]+=1
        for i in range(start,len(adm)):
            v=adm[i]
            if v in S: continue
            T=S|{add(x,v) for x in S}
            if all(x in admset for x in T): dfs(T,i+1)
    dfs({ZERO,G1},0)
    print('possible W: %d; bucket f = 2 mod 16 over them: %s'%(len(seen),dict(res)))
    print('distinct bucket values: %s'%sorted(totals)[:20])
    json.dump(sorted(totals),open('bucket2_values.json','w'))

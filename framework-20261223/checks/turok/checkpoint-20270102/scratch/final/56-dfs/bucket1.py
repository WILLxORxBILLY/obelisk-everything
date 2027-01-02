"""Proof that the f = 1 bucket is a multiple of 16, for every code with blocks d4^4 d8^2 d10.
f = 1 pairs are exactly the pairs (u, v) whose glue classes are fixed by the whole swap group: classes with d10, d8, d8 of kind
E0/E1, every d4 part empty or whole, any free set: a space G_F of 2^9 classes.  The real F = (C/T) within G_F is a subspace
that contains the all-ones class g1 and whose nonzero classes all pass the weight tests (weights 0 mod 4, none below 8).
Lists every such subspace V and computes  sum over g, h in V of c(g, h)  exactly (c = pairs u in g, v in h, weights 8, 8,
overlap 4, from block counts), then checks it mod 16."""
import itertools, math, collections
from functools import lru_cache
K={'d10':5,'d8a':4,'d8b':4}
def dpoly(k,a,b):    # joint counts for E classes a, b (0 = E0, 1 = E1) of a d_2k block: (|x|, |x'|, |x & x'|) -> count
    out=collections.Counter()
    for j in range(k+1):
        if j%2!=a: continue
        for jj in range(k+1):
            if jj%2!=b: continue
            for m in range(0,min(j,jj)+1):
                c=math.comb(k,m)*math.comb(k-m,j-m)*math.comb(k-j,jj-m)
                if c: out[(2*j,2*jj,2*m)]+=c
    return out
D4={(0,0,0):1,(0,4,0):1,(4,0,0):1,(4,4,4):1}     # one d4 block, class 0 with class 0
def mul(p,q,cap=(8,8,4)):
    out=collections.Counter()
    for (a,b,c),u in p.items():
        for (x,y,z),v in q.items():
            if a+x<=cap[0] and b+y<=cap[1] and c+z<=cap[2]: out[(a+x,b+y,c+z)]+=u*v
    return out
BASE=collections.Counter({(0,0,0):1})
for _ in range(4): BASE=mul(BASE,D4)
def single(e):   # weight counts of one class (for the weight tests): e = (e10, e8a, e8b, s)
    e10,ea,eb,s=e; poly=collections.Counter({0:1})
    def m1(p,q):
        o=collections.Counter()
        for a,u in p.items():
            for b,v in q.items(): o[a+b]+=u*v
        return o
    for k,par in ((5,e10),(4,ea),(4,eb)): poly=m1(poly,{2*j:math.comb(k,j) for j in range(k+1) if j%2==par})
    poly=m1(poly,{0:1,4:4,8:6,12:4,16:1})          # four d4 blocks, each empty or whole
    return {w+bin(s).count('1'):n for w,n in poly.items()}
def admissible(e):
    ws=single(e)
    if any(w%4 for w in ws): return False
    return e==(0,0,0,0) or min(ws)>=8
@lru_cache(None)
def c(g,h):
    p=BASE
    for i,k in enumerate((5,4,4)): p=mul(p,dpoly(k,g[i],h[i]))
    sg,sh=g[3],h[3]; key=(bin(sg).count('1'),bin(sh).count('1'),bin(sg&sh).count('1'))
    return sum(v for (a,b,cc),v in p.items() if (a+key[0],b+key[1],cc+key[2])==(8,8,4))
def main():
    global seen,count,bad,vals,adm,admset,g1
    vecs=[(a,b,cc,s) for a in (0,1) for b in (0,1) for cc in (0,1) for s in range(64)]
    adm=[v for v in vecs if admissible(v)]
    g1=(1,0,0,63)
    print('classes fixed by every swap: %d; admissible: %d; all-ones class admissible: %s'%(len(vecs),len(adm),g1 in adm))
    add=lambda x,y:(x[0]^y[0],x[1]^y[1],x[2]^y[2],x[3]^y[3])
    admset=set(adm)
    # enumerate subspaces containing 0 and g1, all of whose elements are admissible (DFS on canonical bases)
    seen=set(); count=0; bad=0; vals=collections.Counter()
    def close(S,v):
        return S|{add(x,v) for x in S}
    def dfs(S,start):
        global count,bad
        key=frozenset(S)
        if key in seen: return
        seen.add(key); count+=1
        tot=sum(c(g,h) for g in S for h in S); vals[tot%16]+=1
        if tot%16: bad+=1
        for i in range(start,len(adm)):
            v=adm[i]
            if v in S: continue
            T=close(S,v)
            if all(x in admset for x in T): dfs(T,i+1)
    dfs({(0,0,0,0),g1},0)
    print('possible subspaces V: %d; their f = 1 bucket mod 16: %s; not a multiple of 16: %d'%(count,dict(vals),bad))
    totals=collections.Counter()
    for key in seen: totals[sum(c(g,h) for g in key for h in key)]+=1
    print('f = 1 bucket totals over the possible subspaces: %s  (observed in real codes: 12336 and 21168)'%dict(sorted(totals.items())))
    print('every observed value is among them: %s'%({12336,21168}<=set(totals)))
if __name__=='__main__': main()

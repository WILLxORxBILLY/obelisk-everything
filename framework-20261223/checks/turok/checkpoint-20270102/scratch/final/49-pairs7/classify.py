"""Exhaustive classification of the glue codes of a block pattern (length 48).  Blocks: d_2k (k >= 2; d4 counted as k = 2),
e8, free places.  A class: one kind per d block (0 = E0, 1 = E1, 2 = X0, 3 = X1; the group law is XOR) and a free set (e8 has
one class).  A code is a subspace of classes of dimension (glue dimension)/2 in which every nonzero class has all weights
0 mod 4 and none below 8.  For each code: A8 and t from block counts (exact).  Lists every possible code."""
import itertools, collections, sys, json, math
from functools import lru_cache
sys.setrecursionlimit(10000)
from bucket8 import djoint, dsingle
E8W=[]
for t0 in range(8):
    for A in itertools.combinations(range(1,8),2):
        E8W.append(sum(1<<(x^t0) for x in {0,A[0],A[1],A[0]^A[1]}))
E8W=sorted(set(E8W)); E8C=sorted(set([0,255]+E8W))
assert len(E8C)==16
E8S={0:1,4:14,8:1}
E8J=collections.Counter((bin(x).count('1'),bin(y).count('1'),bin(x&y).count('1')) for x in E8C for y in E8C)
def setup(pattern,nfree):
    ks=[int(b[1:])//2 for b in pattern if b.startswith('d')]; ne8=sum(1 for b in pattern if b=='e8')
    return ks,ne8,nfree
def single(P,g):
    ks,ne8,nf=P; poly=collections.Counter({0:1})
    def m1(p,q):
        o=collections.Counter()
        for a,u in p.items():
            for b,v in q.items(): o[a+b]+=u*v
        return o
    for k,kd in zip(ks,g[0]): poly=m1(poly,dsingle(k,kd))
    for _ in range(ne8): poly=m1(poly,E8S)
    return {w+bin(g[1]).count('1'):n for w,n in poly.items()}
def joint(P,g,h):
    ks,ne8,nf=P; p=collections.Counter({(0,0,0):1})
    def mul(p,q):
        o=collections.Counter()
        for (a,b,c),u in p.items():
            for (x,y,z),v in q.items():
                if a+x<=8 and b+y<=8 and c+z<=4: o[(a+x,b+y,c+z)]+=u*v
        return o
    for k,a,b in zip(ks,g[0],h[0]): p=mul(p,djoint(k,a,b))
    for _ in range(ne8): p=mul(p,E8J)
    sg,sh=g[1],h[1]; key=(bin(sg).count('1'),bin(sh).count('1'),bin(sg&sh).count('1'))
    return sum(v for (x,y,z),v in p.items() if (x+key[0],y+key[1],z+key[2])==(8,8,4))
def add(g,h): return (tuple(a^b for a,b in zip(g[0],h[0])),g[1]^h[1])
def classify(pattern,nfree,g1):
    P=setup(pattern,nfree); ks=P[0]; dim=2*len(ks)+nfree; half=dim//2
    Z=(tuple(0 for _ in ks),0)
    cls=[(kd,s) for kd in itertools.product(range(4),repeat=len(ks)) for s in range(1<<nfree)]
    sing={}
    for g in cls:
        ws=single(P,g); ok=all(w%4==0 for w in ws) and (g==Z or min(ws)>=8); sing[g]=(ok,ws)
    adm=[g for g in cls if sing[g][0] and g!=Z]; admset=set(adm)
    codes=[]; seen=set()
    def dfs(S,basis,start):
        key=frozenset(S)
        if key in seen: return
        seen.add(key)
        if len(basis)==half: codes.append(key); return
        for i in range(start,len(adm)):
            v=adm[i]
            if v in S: continue
            T=S|{add(x,v) for x in S}
            if all(x==Z or x in admset for x in T): dfs(T,basis+[v],i+1)
    assert sing[g1][0], 'all-ones class must pass'
    dfs({Z,g1},[g1],0)
    # canonical: each subspace found via many bases; dedupe
    codes=list(set(codes))
    res=[]
    for C in codes:
        A8=sum(sing[g][1].get(8,0) for g in C)
        t=sum(joint(P,g,h) for g in C for h in C)
        res.append((A8,t))
    return dim,len(adm),len(codes),res
if __name__=='__main__':
    pats={'d4^2 e8 d10^3':(['d4','d4','e8','d10','d10','d10'],2,((0,0,1,1,1),3)),'d4 d6^3 d12 d14':(['d4','d6','d6','d6','d12','d14'],0,((0,1,1,1,0,1),0))}
    out={}
    for name,(pat,nf,g1) in pats.items():
        dim,na,nc,res=classify(pat,nf,g1)
        c=collections.Counter(res); out[name]=c
        print('%-18s glue dimension %d; passing classes %d; possible codes (glue subspaces) %d; (A8, t) values: %s'%(name,dim,na,nc,dict(c)),flush=True)
    a,b=out.values()
    print('(A8, t) in both patterns: %s'%sorted(set(a)&set(b)))

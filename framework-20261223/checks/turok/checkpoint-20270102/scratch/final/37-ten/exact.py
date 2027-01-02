"""Exact stage-2 word-only tables: counts of ordered triples (lengths^2, x.y, x.z, y.z), from the triple classes, with
Laurent polynomials as dicts {(e12,e13,e23): count} (exponents = raw inner products).  Same algebra as gf.py."""
import itertools, collections
from gf import REG, regions, set_partitions
def mul(a,b):
    out=collections.defaultdict(int)
    for (x1,y1,z1),c1 in a.items():
        for (x2,y2,z2),c2 in b.items(): out[(x1+x2,y1+y2,z1+z2)]+=c1*c2
    return {k:v for k,v in out.items() if v}
def add(a,b,s=1):
    out=dict(a)
    for k,v in b.items(): out[k]=out.get(k,0)+s*v
    return {k:v for k,v in out.items() if v}
def scal(a,c): return {k:v*c for k,v in a.items()} if c else {}
ONE={(0,0,0):1}
def pw(a,n):
    r=ONE
    for _ in range(n): r=mul(r,a)
    return r
G={}
def g(a,group):
    key=(a,group)
    if key in G: return G[key]
    slots=[j for j in range(3) if a[j] or j in group]; out=collections.defaultdict(int)
    for sg in itertools.product((-1,1),repeat=len(slots)):
        x=[0,0,0]
        for j,s in zip(slots,sg): x[j]=s*(2 if j in group else 1)
        out[(x[0]*x[1],x[0]*x[2],x[1]*x[2])]+=1
    G[key]=dict(out); return G[key]
def value(n,marked):
    total={}
    for assign in itertools.product(*[[a for a in REG if a[j]==0 and n[a]>0] for j in marked]):
        byreg={}
        for j,a in zip(marked,assign): byreg.setdefault(a,[]).append(j)
        prod=ONE
        for a in REG:
            js=byreg.get(a,[])
            if not js:
                if n[a] and any(a): prod=mul(prod,pw(g(a,()),n[a]))
                continue
            s={}
            for part in set_partitions(js):
                k=len(part)
                if k>n[a]: continue
                ff=1
                for i in range(k): ff*=n[a]-i
                term=scal(pw(g(a,()),n[a]-k) if any(a) else ONE,ff)
                for grp in part: term=mul(term,g(a,tuple(grp)))
                s=add(s,term)
            prod=mul(prod,s)
        total=add(total,prod)
    return total
def tables(C,N):
    out={}
    for key,cnt in C.items():
        n=regions(key,N); w=key[:3]
        for ch in itertools.product(*[[(0,2)] if wj==8 else [(0,1),(1,2)] for wj in w]):
            marked=[j for j in range(3) if w[j]==4 and ch[j][0]]
            lens=tuple(4 if (w[j]==8 or ch[j][0]) else 2 for j in range(3))
            for e,c in value(n,marked).items():
                k=lens+e; out[k]=out.get(k,0)+cnt*c
    return {k:v for k,v in out.items() if v}

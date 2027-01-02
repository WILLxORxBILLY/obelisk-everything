from pysat.solvers import Cadical153
import itertools, sys, time
SUM=0
# things: start items and chosen made ones ('a','b') meaning [a,b], which is there only if D(a,b)=1. Constraints as in own.c, left side only.
def check(items,made,facts,core=False):
    T=list(items)+list(made); V={}; nv=[0]
    def new(): nv[0]+=1; return nv[0]
    D={(a,b):new() for a in T for b in T}; S=Cadical153(); cl=[]
    add=cl.append; ex={a:None for a in items}
    def cond(c):   # list of literals that must hold for c to be there
        if not isinstance(c,tuple): return []
        return cond(c[0])+cond(c[1])+[D[c]] if c in D else cond(c[0])+cond(c[1])+[D[c[0],c[1]]]
    neg=lambda c:[-l for l in dict.fromkeys(cond(c))]
    for a in T: add(neg(a)+[-D[a,a]])
    for c in made:
        u,v=c; g={}
        for r in itertools.product((0,1),repeat=2): g[r]=new()
        lit=lambda a,w,val: D[a,w] if val else -D[a,w]
        for w in T:
            for r in g:
                pre=[-lit(u,w,r[0]),-lit(v,w,r[1])]+neg(c)+neg(w)
                add(pre+[-D[c,w],g[r]]); add(pre+[D[c,w],-g[r]])
        h={r:new() for r in itertools.product((0,1),repeat=2)}
        for w in T:
            for r in h:
                pre=[-lit(w,u,r[0]),-lit(w,v,r[1])]+neg(c)+neg(w)
                add(pre+[-D[w,c],h[r]]); add(pre+[D[w,c],-h[r]])
        if SUM:   # known: a two-way pair makes the sum (level 1: but for the place 0 0; level 2: everywhere)
            for w in T:
                for side in (0,1):
                    E=(lambda p:D[p,w]) if side==0 else (lambda p:D[w,p])
                    for r in itertools.product((0,1),repeat=2):
                        if r==(0,0) and (SUM==1 or (SUM==3 and side==1)): continue
                        add(neg(c)+neg(w)+[-D[v,u],-(E(u) if r[0] else -E(u)),-(E(v) if r[1] else -E(v)),E(c) if r[0]^r[1] else -E(c)])
        # new
        add(neg(c)+[D[c,u],D[c,v]])
        for s in (u,v):   # not (c u = s u and c v = s v)
            for x1,x2 in itertools.product((0,1),repeat=2): add(neg(c)+[-lit(c,u,x1),-lit(s,u,x1),-lit(c,v,x2),-lit(s,v,x2)])
    for (a,b),val in facts:
        if val=="same": add([-D[a,b],D[b,a]]); add([D[a,b],-D[b,a]])
        else: add([D[a,b] if val else -D[a,b]])
    for c in cl: S.add_clause(list(dict.fromkeys(c)))
    r=S.solve(); S.delete(); return r
def grow(items,facts,cands,k):
    for m in range(0,k+1):
        for made in itertools.combinations(cands,m):
            s=set(made)
            if any(isinstance(x,tuple) and x not in s for c in made for x in c): continue
            if not check(items,made,facts): return made
    return None
def terms(items,depth):
    T=list(items)
    for _ in range(depth): T+= [t for t in ((a,b) for a in T for b in T) if t not in T]
    return [t for t in T if isinstance(t,tuple)]

def least(items,base,facts,cands,kmax,limit=90,all_=False):
    t0=time.time()
    for k in range(0,kmax+1):
        found=[]
        for m in itertools.combinations([c for c in cands if c not in base],k):
            s=set(base)|set(m)
            if any(isinstance(x,tuple) and x not in s for c in m for x in c): continue
            if time.time()-t0>limit: return "time",k
            if not check(items,list(base)+list(m),facts):
                found.append(m)
                if not all_: return found
        if found: return found
    return None

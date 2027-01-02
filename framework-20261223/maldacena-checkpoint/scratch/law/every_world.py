# Laws that read only which meanings are present, name nothing, and act in EVERY world that has an other pair. Do they still leave something out?
import random
from itertools import combinations
def B(m,n,p): return sum((m>>2*i&1)*(n>>2*i+1&1)+(m>>2*i+1&1)*(n>>2*i&1) for i in range(p))%2
def pieces(P,p):
    P=set(P); out=[]
    while P:
        u=P.pop(); c={u}; t=[u]
        while t:
            m=t.pop()
            for x in [x for x in P if B(m,x,p)]: P.discard(x); c.add(x); t.append(x)
        out.append(frozenset(c))
    return out
def biggest(P,u,v,p):            # act only in the pieces with the most meanings present
    ps=[c for c in pieces(P,p) if len(c)>1]; top=max(map(len,ps)); return any(u in c and len(c)==top for c in ps)
def deg(P,u,p): return sum(B(u,x,p) for x in P)
def inner(P,u,v,p):              # in a world shaped like a path of four, or that plus the sum of its two inner ones: only inside that inner triple. Elsewhere: every pair
    P=set(P); d=sorted(deg(P,x,p) for x in P)
    if len(P)==4 and d==[1,1,2,2]: T={x for x in P if deg(P,x,p)==2}
    elif len(P)==5 and d==[2,2,3,3,4]:
        T={x for x in P if deg(P,x,p)>=3}
    else: return True
    return u in T and v in T
def check(law,p,trials=4000,seed=1):
    rng=random.Random(seed); size=4**p; silent=named=0
    worlds=[set(c) for k in range(2,5) for c in combinations(range(1,size),k)] if p==2 else []
    for _ in range(trials): worlds.append(set(rng.sample(range(1,size),rng.randint(2,min(size-1,14)))))
    for P in worlds:
        o=[(u,v) for u in P for v in P if B(u,v,p)]
        if o and not any(law(P,u,v,p) for u,v in o): silent+=1
        a=rng.randrange(1,size); t=lambda m:m^a if B(a,m,p) else m; Q={t(m) for m in P}
        named+=any(law(P,u,v,p)!=law(Q,t(u),t(v),p) for u,v in o)
    return len(worlds),silent,named
def run(law,start,p,acts,never,seed):
    rng=random.Random(seed); size=4**p; c={m:1 for m in start}; done={}
    for _ in range(acts):
        P=set(c); o=[(u,v) for u in P for v in P if B(u,v,p) and len(done.get((u,v),()))<c[u]*c[v] and law(P,u,v,p)]
        if not o: return "stopped"
        if any((u,v) in never for u,v in o): return "allowed what it should not"
        u,v=rng.choice(o); d=done.setdefault((u,v),set())
        while True:
            q=(rng.randrange(c[u]),rng.randrange(c[v]))
            if q not in d: break
        d.add(q); c[u^v]=c.get(u^v,0)+1
    return "goes on"
small=[1,2,3]; large=[4*m for m in range(1,16)]
print("A. act only in the biggest pieces")
print("   worlds tested, worlds with an other pair where nothing acts, turns that change the answer:",check(biggest,2),check(biggest,3))
print("   one pair beside two pairs, closed:",{run(biggest,small+large,3,150,{(u,v) for u in small for v in small},s) for s in range(8)})
print("B. path of four: only inside its inner triple")
print("   worlds tested, worlds with an other pair where nothing acts, turns that change the answer:",check(inner,2))
print("   path 1-2-5-8:",{run(inner,[1,2,5,8],2,300,{(1,2),(2,1),(5,8),(8,5)},s) for s in range(8)})

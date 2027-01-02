# "Every other pair acts is the only choice in every round exactly when the start holds each reached meaning equally often" -- tested under four ways of counting.
import itertools, random, sys
from collections import Counter
sys.path.insert(0,'/tmp/claude-0/s/717049487620/scratchpad/audit13/my')
def B(u,v,k): return bin((u>>k)&(v&((1<<k)-1))).count('1')+bin((v>>k)&(u&((1<<k)-1))).count('1')&1
def mk(k):
    N=1<<2*k; b=[[B(u,v,k) for v in range(N)] for u in range(N)]
    T=[tuple(x^a if b[a][x] else x for x in range(N)) for a in range(1,N)]
    e=tuple(range(N)); G={e}; f=[e]
    while f:
        g=f.pop()
        for t in T:
            h=tuple(t[i] for i in g)
            if h not in G: G.add(h); f.append(h)
    return b,list(G)
def reach(S,b):
    S=set(S)
    while True:
        n={u^v for u in S for v in S if b[u][v]}-S
        if not n: return S
        S|=n
def parts(S,b):
    S=set(S); out=[]
    while S:
        x=S.pop(); c={x}; f=[x]
        while f:
            y=f.pop()
            for z in [z for z in S if b[y][z]]: S.discard(z); c.add(z); f.append(z)
        out.append(c)
    return out
def one_orbit(m,b,G):
    keep=[g for g in G if all(m[g[x]]==c for x,c in m.items())]
    pr=[(u,v) for u in m for v in m if b[u][v]]
    u,v=pr[0]; return {(g[u],g[v]) for g in keep}==set(pr)
def test(m0,b,G,once,both,rounds=5):
    m0=Counter({x:c for x,c in m0.items() if c}); m=Counter(m0)
    for r in range(rounds):
        if not one_orbit(m,b,G): return False,r
        add=Counter()
        for u in m:
            for v in m:
                if b[u][v] and (both or u<v): add[u^v]+=m[u]*m[v]
        m=Counter(m0 if once else m); m.update(add)
    return True,rounds
rng=random.Random(7)
for k in (1,2):
    b,G=mk(k); N=1<<2*k
    if k==1: starts=[dict(zip(range(4),c)) for c in itertools.product(range(3),range(7),range(7),range(7))]
    else:
        starts=[]
        sets=[set(s) for r in range(2,6) for s in itertools.combinations(range(1,16),r)]
        rng.shuffle(sets)
        for s in sets[:500]: starts.append({x:1 for x in s}); starts.append({x:rng.choice((1,2)) for x in s})
        seen=set()
        for s in sets:
            t=frozenset(reach(s,b))
            if t in seen: continue
            seen.add(t)
            for c in (1,2):
                starts.append({x:c for x in t}); d={x:c for x in t}; d[next(iter(t))]+=1; starts.append(d)
            d={x:1 for x in t}; d[0]=2; starts.append(d)
            ps=parts(t,b)
            if len(ps)>1:
                d={x:1 for x in t}
                for x in ps[0]: d[x]=2
                starts.append(d)
    for once in (True,False):
        for both in (True,False):
            tab=Counter(); ex={}
            for m0 in starts:
                m0={x:c for x,c in m0.items() if c}; T=reach(m0,b); ps=[p for p in parts(T,b) if len(p)>1]
                if not ps: continue
                uni=len({m0.get(w,0) for w in T})==1; uni_big=len({m0.get(w,0) for p in ps for w in p})==1
                ok,r=test(m0,b,G,once,both)
                hang='hangs' if len(parts(T,b))==1 else ('0 or silent item' if len(ps)==1 else '%d parts'%len(ps))
                key=(hang,'equal' if uni else 'not equal','forced' if ok else 'not'); tab[key]+=1
                if uni!=ok and key not in ex: ex[key]=(m0,r)
            print('rank',2*k,'| each pair of entries acts',('once' if once else 'again each round'),'|',('x on y and y on x' if both else 'one act per unordered pair'),dict(tab))
            for a,e in ex.items(): print('     EXCEPTION',a,e)

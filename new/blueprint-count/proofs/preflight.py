"""Exact count of reachable and completable two-partition keys."""
from collections import Counter
from functools import lru_cache
from itertools import product

def preflight(P,Q):
    assert len(P)==len(Q) and all(p in (0,1) and q>=0 for p,q in zip(P,Q))
    if sum((2*p-1)*(q%2) for p,q in zip(P,Q)) != sum(Q)%2: return 0
    if sum(Q) and not any(p and q for p,q in zip(P,Q)): return 0
    # Flags 1,2,4,8: nonempty, positive used, spare exists, enabled spare.
    total=0
    for r in (0,1):
        root=Counter({(0,0):1})
        for p in (1,0):
            caps=sorted((q for z,q in zip(P,Q) if z==p and q),reverse=True)
            if not caps: continue
            prev=[Counter() for _ in range(caps[0]+1)]
            prev[-1]=root
            for q in caps:
                out=[Counter() for _ in range(q+1)]
                available=Counter()
                for v in range(len(prev)-1,-1,-1):
                    available.update(prev[v])
                    if v>q: continue
                    delta=(2*p-1)*(v&1)
                    flags=(1+2*p if v else 0) | ((4+8*(p^r^(v&1))) if v<q else 0)
                    for (e,f),count in available.items():
                        out[v][e+delta,f|flags]+=count
                prev=out
            root=Counter()
            for row in prev: root.update(row)
        total+=sum(count for (e,f),count in root.items()
                   if e==r and f&3!=1 and f&12!=4)
    return total

def direct(P,Q):
    """Enumerate actual paid continuations. Collect only live keys."""
    live=set()
    @lru_cache(None)
    def visit(c):
        ok=c==Q
        for i,(v,q,p) in enumerate(zip(c,Q,P)):
            if v<q and (p^((sum(c)-v)&1)):
                ok |= visit(c[:i]+(v+1,)+c[i+1:])
        if ok:
            live.add(tuple(tuple(sorted(v for v,p in zip(c,P) if p==b and v))
                           for b in (1,0)))
        return ok
    visit((0,)*len(Q))
    return len(live)

if __name__=='__main__':
    ncases=0
    for n in range(6):
        for a in product(range(6),repeat=n):
            P=tuple(i%2 for i in a)
            Q=tuple(i//2 for i in a)
            x=preflight(P,Q)
            assert x==direct(P,Q),(P,Q,x)
            ncases+=1
    for n in range(1,5):
        for a in product(range(6),repeat=n):
            P=tuple(i%2 for i in range(n))
            assert preflight(P,a)==direct(P,a),(P,a)
            ncases+=1
    print('Literal reachability and completion matched',ncases,'banks')
    print('Original panel',preflight((1,0,1,0),(2,2,2,2)),'live keys')
    for m in (2,4,8,16,32,64):
        P=(1,)*m+(0,)*m
        Q=tuple(range(2,2*m+1,2))*2
        print('Staircase',2*m,'actors',sum(Q),'payments',preflight(P,Q),'live keys')

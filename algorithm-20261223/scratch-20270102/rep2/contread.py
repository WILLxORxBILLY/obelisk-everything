import itertools, functools
V=range(8)
def span(gens):
    s={0}
    for g in gens: s|={x^g for x in s}
    return frozenset(s)
subs=sorted({span(c) for k in range(4) for c in itertools.combinations(range(1,8),k)},key=lambda s:(len(s),sorted(s)))
assert len(subs)==16
named=sorted({span(c) for k in range(4) for c in itertools.combinations([1,2,4],k)},key=len)
full=frozenset(V)
def ans(W,U): return span(list(W)+list(U))==full
def fixed_min(menu):
    for k in range(4,len(menu)+1):
        for Q in itertools.combinations(menu,k):
            if len({tuple(ans(W,U) for U in Q) for W in subs})==16: return k
def adaptive(menu):
    @functools.lru_cache(None)
    def depth(C):
        if len(C)<=1: return 0
        best=99
        for U in menu:
            y=frozenset(W for W in C if ans(W,U)); n=C-y
            if y and n: best=min(best,1+max(depth(y),depth(n)))
        return best
    return depth(frozenset(subs))
yes_counts=sorted({sum(ans(W,U) for W in subs) for U in subs})
# irreversible runs: a run is a strictly increasing chain of menu subspaces; transcript = index of first yes (or none)
def chains(menu):
    out=[]
    def ext(ch):
        out.append(tuple(ch))
        for U in menu:
            if ch[-1]<U: ext(ch+[U])
    for U in menu: ext([U])
    return out
def max_transcripts(menu):
    best=0
    for ch in chains(menu):
        best=max(best,len({next((i for i,U in enumerate(ch) if ans(W,U)),-1) for W in subs}))
    return best
def preparations(menu):
    chs=chains(menu)
    parts=[]
    for ch in chs: parts.append([next((i for i,U in enumerate(ch) if ans(W,U)),-1) for W in subs])
    @functools.lru_cache(None)
    def need(C):
        if len(C)<=1: return 0
        best=99
        for p in parts:
            groups={}
            for i in C: groups.setdefault(p[i],[]).append(i)
            if len(groups)>1: best=min(best,1+max(need(frozenset(g)) for g in groups.values()))
        return best
    return need(frozenset(range(16)))
for name,menu in (("named",named),("every",subs)):
    print(name, len(menu), "fixed",fixed_min(menu),"adaptive",adaptive(menu),"transcripts",max_transcripts(menu),"preparations",preparations(menu))
print("yes counts",yes_counts)

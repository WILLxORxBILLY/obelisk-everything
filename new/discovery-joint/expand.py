"""Work in the current chart coordinates. Pull each as-yet-unseen support across the turn."""
from world import *
blind=sum(1<<j for j,g in enumerate(L) if g.isdisjoint(start))
actors=[v for v in V if q[v]]
assert len(actors)==120
indices={g:i for i,g in enumerate(L)}
def act(a,g):return indices[frozenset(T(a,x) for x in g)]
perms={a:[act(a,g) for g in L] for a in actors}
for p in perms.values():assert all(p[p[i]]==i for i in range(len(L)))
print('actors',len(actors),'blind',blind.bit_count())
def advance(s,a):
    return blind&sum(1<<perms[a][i] for i in items(s))
def probe(choices):
    first=Counter(advance(blind,a) for a in choices)
    pairs=Counter()
    for s,k in first.items():
        for a in choices:pairs[advance(s,a)]+=k
    last=Counter()
    for s,k in pairs.items():
        for f,h in first.items():
            last[(s&f).bit_count()]+=k*h
    print('menu',len(choices),'unique',len(first),len(pairs))
    for d,z in [(1,first),(2,pairs)]:
        r=Counter()
        for s,k in z.items():r[s.bit_count()]+=k
        print(d,sorted(r.items()))
    print(3,sorted(last.items()))
    assert sum(last.values())==len(choices)**3
probe(E);probe(actors)

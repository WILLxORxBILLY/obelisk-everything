"""Independent native-style transition refinement, strategy search and sink formula."""
from itertools import combinations, product
from collections import Counter

def subsets(xs):
    for n in range(len(xs)+1):
        yield from map(frozenset, combinations(xs,n))

def reach(g,x,block=None):
    seen={x}
    queue=[x]
    for a in queue:
        for b in g[a]-seen-{block}:
            seen.add(b)
            queue.append(b)
    return frozenset(seen)

def direct(g,J):
    # Form actual (tail,head) values reachable, with no path storage.
    states={(j,0) for j in J}
    queue=list(states)
    for j,x in queue:
        for y in g[x]:
            if j!=y and (j,y) not in states:
                states.add((j,y))
                queue.append((j,y))
    # Head public. At a fixed head all mismatched actions refuse equally.
    # Successful successors labelled by the actual edge. -1 is refusal.
    c={s:s[1] for s in states}
    while True:
        keys={}
        nxt={}
        for j,x in states:
            key=(x,tuple(-1 if j==y else c[j,y] for y in sorted(g[x])))
            nxt[j,x]=keys.setdefault(key,len(keys))
        if len(keys)==len(set(c.values())):
            return nxt
        c=nxt

def one_run(g,U):
    # Ignore probes whose refusal and success are both known in advance
    # except for legal transportation. An informative refusal identifies y.
    todo=[(0,U)]
    seen=set(todo)
    for x,V in todo:
        if len(V)<=1:
            return True
        for y in g[x]:
            s=(y,V-{y})
            if s not in seen:
                seen.add(s)
                todo.append(s)
    return False

def longest(g,J):
    R=[reach(g,i) for i in range(len(g))]
    def weight(i):
        c={x for x in R[i] if i in R[x]}
        return len(c&J)+max([0]+[weight(y) for y in R[i]-c])
    return weight(0)

def sinks(g):
    R=[reach(g,i) for i in range(len(g))]
    return {R[x] for x in R[0] if all(x in R[y] for y in R[x])}

def closed_cost(D,S):
    bad=[d for d in D if d!=S]
    pair=any(a|b==S for a,b in combinations(bad,2))
    return max(0,len(bad)-1-int(pair))

def audit(g):
    J=frozenset(range(1,len(g)))
    reach0=reach(g,0)
    S=sinks(g)
    miss={j:reach(g,0,j) for j in J}
    D={j:frozenset(c for c in S if j in c or not (c & miss[j])) for j in J}
    assert S
    for a,b in combinations(D.values(),2):
        assert not (a&b) or a<=b or b<=a
    def price(U):
        return closed_cost([D[j] for j in U],S)
    cls=direct(g,J)
    profiles={}
    for U in subsets(J):
        cut=len({cls[j,0] for j in U})==len(U)
        live=one_run(g,U)
        durable=all(len({j for (j,x),y in cls.items() if y==c and j in U})<=1
                    for c in set(cls.values()))
        assert cut==(len(U-reach0)<=1)
        assert live==(longest(g,U)>=len(U)-1)
        assert durable==all(sum(c not in D[j] for j in U)<=1 for c in S)
        assert durable<=live<=cut
        profiles[U]=cut,live,durable
    for U in subsets(J):
        costs=[min(len(U-V) for V in subsets(U) if profiles[V][i]) for i in range(3)]
        assert costs==[max(0,len(U-reach0)-1),max(0,len(U)-1-longest(g,U)),price(U)]
    # A composable menu includes all nontrivial reachability shortcuts.
    if all(g[i]==reach(g,i)-{i} for i in range(len(g))):
        assert all(D[j]=={c for c in S if j in c} for j in J)
    return Counter(profiles.values())

if __name__=='__main__':
    for n in (2,3,4):
        V=range(n)
        graphs=0
        rows=Counter()
        for g in product(*(tuple(subsets(set(V)-{v})) for v in V)):
            rows+=audit(g)
            graphs+=1
        print(n,'vertices',graphs,'graphs',sum(rows.values()),'untested sets incl empty')
        print('  local, single run, persistent',sorted(rows.items()))
    # Explicit failures of the converses.
    for name,g in [('fork',({1,2},set(),set(),set())),
                   ('escape',({1,3},{2},set(),set())),
                   ('chain',({1},{2},{3},set())),
                   ('shortcuts',({1,2,3},{2,3},{3},set()))]:
        print(name, 'all three candidates',(len(set(range(1,4))-reach(g,0))<=1, one_run(g,frozenset([1,2,3])),
               len(set(direct(g,{1,2,3}).values()))==len(direct(g,{1,2,3}))))

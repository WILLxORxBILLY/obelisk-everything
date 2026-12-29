"""Check fresh handoffs by closing raw labeled undirected graphs with edge history."""
from collections import defaultdict
from itertools import combinations

def edge(i,j):
    return (min(i,j), max(i,j))

def turn(g,a,b):
    assert edge(a,b) in g
    return g ^ frozenset(edge(b,u+v-a) for u,v in g if a in (u,v) and b not in (u,v))

def menu(g,added):
    for i,j in (g if added is None else added):
        for a,b in ((i,j),(j,i)):
            h = turn(g,a,b)
            yield (a,b),(h,h-g)

def close(roots):
    table = {}
    todo = list(roots)
    while todo:
        p = todo.pop()
        if p in table: continue
        table[p] = dict(menu(*p))
        todo.extend(table[p].values())
    live = set(table)
    while True:
        v = {s for s in live if live.intersection(table[s].values())}
        if v == live: break
        live = v
    return table, {s:{a:t for a,t in table[s].items() if t in live} for s in live}

def cover(menus):
    # A tag chooses one send among the sends that work for every history carrying it.
    calls = sorted(set.union(*map(set,menus)))
    for size in range(1,len(calls)+1):
        for choices in combinations(calls,size):
            if all(m.intersection(choices) for m in menus): return choices
    raise AssertionError('empty live menu')

def assign(n):
    # For n >= 6 give every edge an owner, with each nonempty list of length >= 3.
    owners = defaultdict(list)
    for i,j in combinations(range(n),2):
        if j==5 and i<5: d=i
        elif j<5: d=i if j-i in (1,2) else j
        else: d=j
        owners[d].append(i+j-d)
    assert all(len(v)>=3 for v in owners.values())
    return owners

def check(n):
    nodes = set(range(n))
    full = frozenset(combinations(range(n),2))
    roots = [(full-{e},None) for e in full]
    table,safe = close(roots)
    if n<4:
        assert not safe
        return
    groups = defaultdict(set)
    seen = set()
    for s in safe:
        g,add = s
        if add is None: continue
        keys = frozenset(safe[s])
        groups[g].add(keys)
        assert len({b for a,b in keys})==1
        # Every new undirected link has exactly one continuing orientation.
        assert len(keys)==len(add) and len(table[s])==2*len(keys)
    for s in roots:
        g,_ = s
        missing, = full-g
        other = nodes-set(missing)
        assert set(safe[s])=={(a,b) for a in other for b in missing}
        always = set(g)
        todo = [(t,b) for (a,b),t in safe[s].items()]
        local = set()
        while todo:
            t,d = todo.pop()
            if (t,d) in local: continue
            local.add((t,d))
            seen.add(t)
            h,opened = t
            assert all(d in e for e in full-h)
            always &= h
            for (i,j),u in table[t].items():
                if j==d:
                    assert u in safe
                    todo.append((u,d))
                else:
                    assert i==d and not table[u]
        assert always == set(combinations(sorted(other),2))
        for i,j in always:
            assert any(edge(i,j) not in t[0] for t in table[s].values())
    assert seen == set(safe)-set(roots)
    choices = {g:cover(ms) for g,ms in groups.items()}
    assert max(map(len,choices.values())) == 4
    assert max(map(len,groups.values())) == 2*(n-2)
    for (g,add),m in safe.items():
        assert set(choices[g]) & set(m)
    if n>=6:
        owners = assign(n)
        policy = {}
        for d,ps in owners.items():
            for k,p in enumerate(ps):
                a = ps[(k+1)%len(ps)]
                even = full-{edge(d,p)}
                odd = turn(even,a,d)
                for g,action in ((even,(a,d)),(odd,(p,d))):
                    assert policy.setdefault(g,action)==action
        for s in roots:
            path = set()
            while s not in path:
                path.add(s)
                s = safe[s][policy[s[0]]]
    print('n',n,'raw with last openings',len(table),'live',len(safe),
          'max tags for one send',max(map(len,choices.values())),
          'for whole menu',max(map(len,groups.values())))

def four():
    # Native example. The three values are distinct, positive against one another.
    def graph(x):
        return frozenset((i,j) for i,j in combinations(range(4),2) if x[i]!=x[j])
    inputs = []
    for d in (0,1):
        for q in (2,3):
            prev = 5-q
            x = [0,0,1,2]
            x[d] = x[prev]
            inputs.append(tuple(x))
            g = graph(x)
            for a in (1-d,prev):
                assert x[a] != x[d]
                x[d] = 3-x[a]-x[d]
                h = graph(x)
                assert turn(g,a,d)==h
                fresh = h-g
                g = h
            assert x == [0,0,1,2] and fresh == {edge(q,d)}
            assert turn(g,q,d)-g and not turn(g,d,q)-g
    print('four native inputs, c=0 a=1 b=2',inputs)

if __name__=='__main__':
    four()
    for n in range(2,10): check(n)

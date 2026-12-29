"""Use only the raw closed table of fresh handoffs to check the first-choice theorem."""
from itertools import combinations
from Fresh import close

def advance(subset, safe):
    return frozenset(t for s in subset for t in safe[s].values())

def check(n):
    full = frozenset(combinations(range(n),2))
    birth = (full-{(0,1)},None)
    table, safe = close([birth])
    roots = safe[birth]
    assert len(roots)==2*(n-2)
    # Gather every reachable state per first choice, with no elapsed-time data.
    reach = {}
    for a,s in roots.items():
        acc = frozenset([s])
        while not advance(acc,safe) <= acc:
            acc |= advance(acc,safe)
        reach[a] = acc
    # The test is recoverability from the very next two sends.
    answers = {}
    for a,states in reach.items():
        for s in states:
            for b,t in safe[s].items():
                for c in safe[t]:
                    answers.setdefault((b,c),set()).add(a)
    if n==4:
        # Reverse the sole productive direction on the fourth step. All
        # four histories become the same terminal comparison graph.
        common = full-{(0,1),(2,3)},frozenset()
        for (a,d),s in roots.items():
            t, = advance(advance({s},safe),safe)
            assert t==(birth[0],{tuple(sorted((d,a)))})
            assert table[t][d,a]==common and not table[common]
        assert len(answers)==12 and all(len(v)==1 for v in answers.values())
        assert all(len(safe[s])==1 for states in reach.values() for s in states)
    # The first equality is on the graph; the second includes recent openings.
    first_graph, first_state = set(), set()
    for a,b in combinations(roots,2):
        if a[1]!=b[1]:
            assert reach[a].isdisjoint(reach[b])
            continue
        x,y = frozenset([roots[a]]),frozenset([roots[b]])
        graph = state = None
        visited = set()
        while (x,y) not in visited:
            visited.add((x,y))
            if graph is None and {g for g,_ in x} & {g for g,_ in y}:
                graph = len(visited)
            if state is None and x & y:
                state = len(visited)
            x,y = advance(x,safe),advance(y,safe)
        first_graph.add(graph)
        first_state.add(state)
    assert first_graph=={3}
    assert first_state==({None} if n==4 else {5})
    if n>=5:
        # From every directed pair of consecutive missing vertices, reach all
        # pairs in a common number of two-send blocks.
        K = set(range(1,n))
        pairs = {(p,q) for p in K for q in K if p!=q}
        for x in pairs:
            target = {x}
            for _ in range(15):
                target = {(q,r) for p,q in target for r in K-{p,q}}
                if target==pairs: break
            assert target==pairs
    print('n',n,'same receiver, different initial senders, first common graph',
          graph,'first common graph with last openings',state)

if __name__=='__main__':
    for n in range(4,10): check(n)

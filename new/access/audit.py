"""Independent exact searches for discrimination on a single continuing target.

Inputs are sets of profiles x with B(p,x)=1. Every binary profile r is available
as the existing total produce(r), including zero. The initial p-reading and every
subsequent p-reading are observed. Failure means no finite identifying experiment.
No timing formula, independence assumption or cap is used in either search.
"""
from collections import Counter, deque
from itertools import combinations
from random import Random
import json

def pairing(a, x, n):
    return sum(((a >> i) & 1) * ((x >> (i ^ 1)) & 1) for i in range(n)) % 2

def predicted(p, xs):
    span = {0}
    for x in xs:
        span |= {x ^ a for a in span}
    rank = len(span).bit_length() - 1
    in_span = int(p in span)
    return rank, in_span, len(xs) - 1 + in_span if rank == len(xs) else None

def fixed(n, p, xs):
    """BFS on unresolved classes sharing the same transcript so far.

    Each queue item represents one fixed word. Further letters apply to every
    remaining class. Singleton transcripts are already identified permanently.
    """
    actors = range(1 << n)
    def row(x):
        return ((x & 0x55) << 1) | ((x & 0xaa) >> 1)
    def read(x):
        return (row(p) & x).bit_count() & 1
    def step(r,x):
        return x ^ r if (row(r) & x).bit_count() & 1 else 0
    if len(xs) == 1:
        return (), 0
    first = (tuple(sorted(xs)),)
    seen = {first}
    queue = deque([(first,())])
    while queue:
        classes, w = queue.popleft()
        for r in actors:
            new = []
            for c in classes:
                output = [step(r,x) for x in c]
                # Equal targets under an identical past can never be separated.
                if len(set(output)) != len(c):
                    break
                for b in (0,1):
                    group = tuple(sorted(x for x in output if read(x) == b))
                    if len(group) > 1:
                        new.append(group)
            else:
                if not new:
                    return w + (r,), len(seen)
                t = tuple(sorted(new))
                if t not in seen:
                    seen.add(t)
                    queue.append((t,w + (r,)))
    return None, len(seen)

def adaptive(n,p,roots):
    """Build all reachable beliefs. Solve the AND/OR graph by least fixed point.

    Each action splits into 0 and 1 subproblems with independent future choices.
    Cycles that cannot reach identification are left outside the winning set.
    Beliefs are bitsets over current profile values, with no trajectory order.
    """
    actors = range(1 << n)
    only = lambda x: 1 << x
    output = [[only((r ^ x) * pairing(r,x,n)) for x in actors] for r in actors]
    positive = sum(only(x) for x in actors if pairing(p,x,n))
    starts = [sum(only(x) for x in xs) for xs in roots]
    graph = {}
    waiting = set(starts)
    while waiting:
        s = waiting.pop()
        if s in graph: continue
        t = s
        values = []
        while t:
            i = t & -t
            values.append(i.bit_length()-1)
            t ^= i
        edges = set()
        if s.bit_count() > 1:
            for row in output:
                after = 0
                for v in values:
                    after |= row[v]
                if after.bit_count() < s.bit_count():
                    continue
                branches = (after & ~positive, after & positive)
                edge = tuple(b for b in branches if b)
                edges.add(edge)
                waiting.update(b for b in edge if b not in graph)
        graph[s] = edges
    wins = {s:0 for s in graph if s.bit_count()==1}
    while True:
        more = {s:1 + min(max(wins[b] for b in edge) for edge in edges if all(b in wins for b in edge))
                for s,edges in graph.items() if s not in wins and any(all(b in wins for b in edge) for edge in edges)}
        if not more: break
        wins.update(more)
    return [wins.get(s) for s in starts], len(graph)

def transcripts(n,p,xs,w):
    rows=[]
    for x in xs:
        t=[pairing(p,x,n)]
        for r in w:
            x = r ^ x if pairing(r,x,n) else 0
            t.append(pairing(p,x,n))
        rows.append(''.join(map(str,t)))
    if len(set(rows)) != len(xs):
        raise AssertionError(('invalid word',n,p,xs,w,rows))
    return rows

def cases(n,p,rng):
    half = [x for x in range(1<<n) if pairing(p,x,n)]
    if n <= 4:
        return [t for k in range(1,len(half)+1) for t in combinations(half,k)]
    # Include independently sampled sets and examples conditioned on whether
    # the probe is in the span. Also sample guaranteed dependent sets.
    out = set()
    for k in range(1,8):
        out.add(tuple(sorted(rng.sample(half,k))))
        if 2 <= k <= 6:
            a = rng.choice(half)
            others = rng.sample([x for x in half if x not in (a,a^p)],k-2)
            out.add(tuple(sorted([a,a^p,*others])))
    for k in [4,5,6,7,8]:
        a,b,c = rng.sample(half,3)
        relation = {a,b,c,a^b^c}
        out.add(tuple(sorted([*relation,*rng.sample([x for x in half if x not in relation],k-4)])))
    return sorted(out,key=lambda xs:(len(xs),xs))

def audit(n,probes,rng):
    counts=Counter()
    times=Counter()
    witnesses={}
    samples=[]
    beliefs=0
    visits=0
    for p in probes:
        roots=cases(n,p,rng)
        costs,size = adaptive(n,p,roots)
        beliefs+=size
        for xs,adaptive_cost in zip(roots,costs,strict=True):
            w,count=fixed(n,p,xs)
            visits+=count
            fixed_cost=None if w is None else len(w)
            rank,span,expected=predicted(p,xs)
            if fixed_cost != adaptive_cost or expected != adaptive_cost:
                raise AssertionError(dict(n=n,p=p,inputs=xs,fixed_word=w,adaptive=adaptive_cost,predicted=expected))
            cost = 'impossible' if fixed_cost is None else str(fixed_cost)
            counts[len(xs),rank,span,cost]+=1
            times[cost]+=1
            row=dict(p=p,inputs=xs,word=w,outputs=None if w is None else transcripts(n,p,xs,w))
            witnesses.setdefault(cost,row)
            if n==6: samples.append(row)
    result=dict(probes=len(probes),cases=sum(times.values()),adaptive_reachable_beliefs=beliefs,
            fixed_bfs_visited=visits,optimal_lengths=dict(sorted(times.items())),
            breakdown=[dict(k=k,rank=r,p_in_span=bool(s),minimum=d,count=v)
                    for (k,r,s,d),v in sorted(counts.items())],
            fixed_witnesses=witnesses)
    if n==6: result['samples']=samples
    return result

if __name__ == '__main__':
    seed=983055
    rng=Random(seed)
    print(json.dumps(dict(seed=seed,rank2=audit(2,range(1,4),rng),rank4=audit(4,range(1,16),rng),
                          rank6_sample=audit(6,rng.sample(range(1,64),4),rng)),indent=2))

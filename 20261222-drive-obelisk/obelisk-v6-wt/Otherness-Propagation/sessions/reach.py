"""Cross-check controlled recovery by a graph search on actual invisible state sets.
Run python3 -B reach.py. Only standard Python is required.
"""
from collections import Counter,deque
from functools import lru_cache
if not __debug__:raise RuntimeError('Use assertions')
def problem(d,geometry='path'):
    n=1<<d
    # The even path adjacency matrix and the off-diagonal all-ones form
    # both give nonsingular alternating pairings in even dimension.
    def B(a,b):
        m=(a<<1)^(a>>1) if geometry=='path' else a^((n-1)*(bin(a).count('1')%2))
        return bin(m&b).count('1')%2
    assert d%2==0 and all(any(B(x,y)for y in range(n))for x in range(1,n))
    turns=[[x^a if B(a,x) else x for x in range(n)]for a in range(n)]
    adj=[[a for a in range(1,n) if B(x,a)] for x in range(n)]
    kernel=[sum(1<<x for x in range(n) if not B(p,x))for p in range(n)]
    def cardinality(K):return bin(K).count('1')
    @lru_cache(None)
    def move(K,a):
        # Each bit is an actual possible difference of states, not a basis vector.
        return sum(1<<y for x,y in enumerate(turns[a])if K>>x&1)
    def solve(A,p):
        A=set(A)
        # Independent breadth-first search, no distance layers from the formula.
        # States at the frontier are sets of differences still invisible now.
        K=kernel[p];seen={K};queue=deque([(K,0)])
        best={1:0}
        while queue:
            K,t=queue.popleft()
            k=d-(cardinality(K).bit_length()-1)
            best.setdefault(k,t)
            if k==d:break
            for a in A:
                J=move(K,a)&kernel[p]
                if J not in seen:
                    seen.add(J);queue.append((J,t+1))
        # Compute the ranks of all counterfactual futures by direct probe orbit.
        orbit={p};independent={0,p};profile=[1]
        while True:
            fresh={turns[a][x]for x in orbit for a in A}-orbit
            rank=profile[-1]
            for x in fresh:
                if x not in independent:
                    independent|={y^x for y in independent};rank+=1
            if rank==profile[-1]:break
            profile.append(rank);orbit.update(fresh)
        # Build an ordered basis by shortest paths in the control graph.
        span={0,p};parent={p:()};q=deque([p]);costs={1:0};run=[];K=kernel[p]
        while q:
            u=q.popleft()
            for a in adj[u]:
                if a not in A or a in parent:continue
                parent[a]=(a,)+parent[u]
                q.append(a)
                if a in span:continue
                span|={y^a for y in span}
                for c in parent[a]:
                    K=move(K,c)&kernel[p]
                    run.append(c)
                rank=len(costs)+1;costs[rank]=len(run)
                assert cardinality(K)==1<<(d-rank)
        assert span==independent
        theory={s:sum(max(0,s-r)for r in profile) for s in range(1,profile[-1]+1)}
        assert best==costs==theory,(A,p,best,costs,theory)
        assert all(sum(1 for k in costs if k==1 or costs[k]-costs[k-1]<=h)==r for h,r in enumerate(profile))
        return tuple(profile),run
    return solve
for d in (2,4):
    solve=problem(d);counts=Counter()
    for m in range(1<<((1<<d)-1)):
        A=[a for a in range(1,1<<d) if m>>(a-1)&1]
        for p in range(1,1<<d):
            profile,run=solve(A,p)
            counts[(profile[-1],len(run))]+=1
    print('all menus and probes, dimension',d,'cases',sum(counts.values()),'by (rank, min steps)',sorted(counts.items()),flush=True)
for d in (2,4,6,8):
    p,run=problem(d)([1<<i for i in range(d)],1)
    assert p==tuple(range(1,d+1)) and len(run)==d*(d-1)//2
    print('path',d,'bits, ranks',p,'steps',len(run),'controls',run)
solve=problem(4,'names')
for A in ((1,2,4),(1,2,4,8)):
    p,run=solve(A,7)
    print('four names, probe 7, controls',A,'ranks',p,'run',run)
assert solve((1,2,4,8),7)==((1,2,4),[8,1,8,2,8])
print('PASS all ranks and minimum costs by actual difference-set search')

from bounds import *
from collections import Counter
from random import Random
from beta import record,beta
from derive import parity
assert __debug__
def compatible(n):
    return sorted({line(x,y) for x,y in combinations(range(1,4**n),2) if not B(x,y)})
def two():
    L=compatible(2)
    # Recover the grid and Petersen forbidden sets from ordinary signed Pauli dependencies.
    from derive import phase,span
    deps=incidence(L)[-1]
    neg=sum(1<<i for i,(x,y,z) in enumerate(L) if phase(x,y)==2)
    bad=[m for m in span(deps) if parity(m&neg)]
    assert Counter(map(count,bad))=={6:10,10:6}
    counts=Counter()
    for m in range(1<<15):
        actual=4 if all(m&u!=u for u in bad) else (8 if m in bad and count(m)==10 else 16)
        a=solve([L[j] for j in bits(m)],2)
        assert a['lower']<=actual<=a['upper']
        counts[(actual,a['lower'],a['upper'])]+=1
    print('Two-cell (exact, lower, upper) -> count',sorted(counts.items()))
def graphs():
    for n in range(2,5):
        L=compatible(n);edges=list(combinations(range(n),2))
        for m in range(1<<len(edges)):
            G=[0]*n
            for j in bits(m):
                a,b=edges[j];G[a]|=1<<b;G[b]|=1<<a
            def N(s):
                u=0
                for j in bits(s):u|=G[j]
                return u
            active=[t for t in L if any(not (N(support(x))&support(y)) for x,y in combinations(t,2))]
            d=max(count(s)-count(N(s)) for s in range(1<<n) if not s&N(s))
            assert solve(active,n)['beta']==1<<(n+d)
        print('Graphs on',n,'cells:',1<<len(edges),'all exact.')
def examples():
    M=json.loads(Path('lines.json').read_text());D=json.loads(Path('boundary.json').read_text())
    rng=Random(7)
    masks=[(1<<26)-1]+D['facets']+D['minima']+[rng.randrange(1<<26) for i in range(100)]
    seen=Counter()
    for m in masks:
        result=solve([M[j] for j in bits(m)],3,limit=500,extra_limit=4)
        v=beta(record([i+1 for i in bits(m)]))
        assert result['lower']<=v<=result['upper']
        seen[v,result['lower'],result['upper']]+=1
    print('Three-cell sample without compiled lookup (exact, lower, upper)',sorted(seen.items()))
    for inside,outside in D['probes']:
        l=[M[j-1] for j in inside]+outside
        assert solve(l,3)['beta']==16 and solve(l[1:],3)['beta']==8
    print('Both outside examples are exactly 8 -> 16.')
if __name__=='__main__':
    examples();graphs();two()

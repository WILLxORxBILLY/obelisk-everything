"""Enumerate assignments without using any group, rank, or orbit classification
to generate the fibres. Compare against the two tests on each actual table."""
from collections import defaultdict, Counter
from itertools import product, combinations
from math import prod

def B(x,y):
    return ((((x & 5)<<1) | ((x & 10)>>1)) & y).bit_count() % 2

def spaces(V):
    known={frozenset([0])}
    todo=list(known)
    while todo:
        s=todo.pop()
        for v in V:
            t=s | {v^w for w in s}
            if t not in known:
                known.add(t)
                todo.append(t)
    return sorted(known, key=lambda s:(len(s),sorted(s)))

def run(N,n,all_graphs):
    V=range(1<<N)
    suff=Counter()
    totals=Counter()
    edges=list(combinations(range(n),2))
    pair=[[B(v,w) for w in V] for v in V]
    graphs=[edges] if not all_graphs else [[e for j,e in enumerate(edges) if c>>j&1]
                for c in range(1<<len(edges))]
    # Dependence of the verdict only on isometry class also checked on every
    # actual proper subspace. Test all n=3 graphs at rank 4.
    for A in spaces(V)[:-1]:
        K={u for u in V if all(pair[u][a]==0 for a in A)}
        R=K&A
        k=len(K).bit_length()-1
        t=len(R).bit_length()-1
        rows=[tuple(pair[v][a] for a in sorted(A)) for v in V]
        hit=[any(pair[v][r] for r in R) for v in V]
        for E in graphs:
            nbr=[{b for a,b in E if i==a}|{a for a,b in E if i==b} for i in range(n)]
            fibres=defaultdict(list)
            for x in product(V,repeat=n):
                g=tuple(rows[v] for v in x),tuple(pair[x[i]][x[j]] for i,j in E)
                fibres[g].append(x)
            totals['assignments']+=len(V)**n
            totals['fibres']+=len(fibres)
            for f in fibres.values():
                x=f[0]
                together=True
                for i in range(n):
                    count=Counter(y[i] for y in f)
                    full=len(count)==len(K)
                    fixed=len({y[:i]+y[i+1:] for y in f})==len(f)
                    test=lambda y: all(any(pair[y[j]][u] for j in nbr[i]) for u in K if u)
                    outcomes={test(y) for y in f}
                    separated=outcomes=={True}
                    if len(outcomes)>1:
                        totals["mixed_tests"]+=1
                        assert E!=edges and k!=t
                        if totals["mixed_tests"]==1:
                            print("mixed neighbour test",sorted(A),E,i,{b:next(y for y in f if test(y)==b) for b in outcomes})
                    assert fixed==separated
                    assert (full and fixed)==(hit[x[i]] and separated)
                    if hit[x[i]]:
                        assert full and len(set(count.values()))==1
                    together &= full and fixed
                    totals['slots']+=1
                    totals['full_without_hit']+=full and not hit[x[i]]
                    totals['fixed_without_hit']+=fixed and not hit[x[i]]
                if together:
                    assert t and n>k
                    suff[k,t]+=1
                    if E==edges:
                        assert len(f)==(1<<(t*(k-t)+t*(t+1)//2))*prod(
                            (2**(2*j)-1)*2**(2*j-1) for j in range(1,(k-t)//2+1))
    print('N',N,'n',n,'graphs',len(graphs),dict(totals),'both at every slot (k,t)',dict(suff))
    if n==3 and N==4:
        assert set(suff)=={(1,1),(2,2)}
    return totals

for n in range(1,5):
    run(2,n,True)
run(4,2,True)
run(4,3,True)
# Smallest case where the hidden space itself has a positive comparison
# and all four projections must be full. One visible word, rank four.
V=range(16)
A={0,1}
x=(2,2^4,2^8,2^4^8)
edges=list(combinations(range(4),2))
def record(y):
    return tuple(B(v,1) for v in y),tuple(B(y[i],y[j]) for i,j in edges)
target=record(x)
f=[y for y in product(V,repeat=4) if record(y)==target]
assert len(f)==48
for i in range(4):
    assert len({y[:i]+y[i+1:] for y in f})==48
    assert sorted(Counter(y[i] for y in f).values())==[6]*8
print('N 4 n 4 k 3 t 1 designated circuit',target,len(f),'lifts, 6 for each of 8 values in every slot')

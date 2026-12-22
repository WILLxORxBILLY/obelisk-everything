"""Independent, finite incidence calculation. One bit per port in each attachment."""
from itertools import combinations,product,permutations
from collections import Counter,defaultdict
from functools import lru_cache
def odd(a,b): return bin(a&b).count("1")%2
def word(edges,mask):
    a=0
    for i,x in enumerate(edges):
        if mask>>i&1:a^=x
    return a
def support(edges):
    return tuple(sorted(sum(((e>>j)&1)<<i for i,e in enumerate(edges)) for j in range(8) if any(e>>j&1 for e in edges)))
@lru_cache(None)
def gram(edges):return tuple(odd(a,b) for a in edges for b in edges)
@lru_cache(None)
def kernel(edges):return tuple(k for k in range(1<<len(edges)) if word(edges,k)==0)
def view(edges):return tuple((bool(a&b),odd(a,b)) for a,b in combinations(edges,2))
def step(edges,i,j):
    assert i!=j and odd(edges[i],edges[j])
    s=list(edges)
    s[j]^=s[i]
    return tuple(s)
def future(edges):
    return (view(edges),tuple((i,j,view(step(edges,i,j))) for i,j in permutations(range(len(edges)),2) if odd(edges[i],edges[j])))
def check():
    # A partition of 2m endpoint slots with no identified pair. Canonical port numbering.
    def generate(left,used,edges):
        if not left:
            yield edges
            return
        for i in range(used+1):
            for j in range(i+1,max(i+1,used)+1):
                yield from generate(left-1,max(used,j+1),edges+((1<<i)|(1<<j),))
    for n in (2,3,4):
        reps={support(e):e for e in generate(n,0,())}
        ks,now,probe,g=set(),set(),set(),set()
        tests=0
        for e in reps.values():
            ks.add((gram(e),kernel(e)))
            now.add(view(e)); probe.add(future(e));g.add(gram(e))
            for i,j in permutations(range(n),2):
                if not odd(e[i],e[j]):continue
                f=step(e,i,j)
                assert step(f,i,j)==e
                assert kernel(f)==tuple(k for k in range(1<<n) if (k^(((k>>j)&1)<<i)) in kernel(e))
                for k in range(n):
                    assert bool(e[i]&e[j]&e[k])==(bool(e[i]&e[k]) and bool(e[j]&e[k]) and f[j]!=e[k])
                    if k!=j: assert odd(f[j],f[k])==(odd(e[j],e[k])^odd(e[i],e[k]))
                    tests+=1
        assert len(ks)==len(probe)==len(reps)
        print(n,'owners. Gram, immediate, one-step, Gram+kernel, topology, membership tests:',len(g),len(now),len(probe),len(ks),len(reps),tests)
    s,t=(3,6,10),(3,6,5)
    assert gram(s)==gram(t) and view(s)==view(t)
    assert future(s)!=future(t)
    print('star, triangle kernels',kernel(s),kernel(t))
    print('after pivot, meet and odd',view(step(s,0,1))[-1],view(step(t,0,1))[-1])
    assert all(odd(word(s,i),word(s,j))==odd(word(t,i),word(t,j)) for i in range(8) for j in range(8))
    # Independently enumerate an unlabeled-port check via all choices of three wires.
    pool=[(1<<a)|(1<<b) for a,b in combinations(range(6),2)]
    print('all 15^3 named choices on six ports by wiring',len({support(x) for x in product(pool,repeat=3)}))
if __name__=='__main__':check()

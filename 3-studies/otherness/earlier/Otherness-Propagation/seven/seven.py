"""Exhaustive tests over the six-dimensional even subspace of F2^7.
Run with standard Python 3.9 or newer. No third-party dependencies.
"""
from itertools import permutations, product
from collections import Counter

I = tuple(range(7))
def weight(x): return bin(x).count("1")
V = [v for v in range(128) if weight(v)%2 == 0]
nonzero = V[1:]
def dot(u,v): return weight(u&v)%2
def apply(p,v):
    return sum(1<<p[i] for i in I if v & (1<<i))
def compose(p,q): return tuple(p[j] for j in q)
def swap(i):
    a=list(I)
    a[i],a[i+1]=a[i+1],a[i]
    return tuple(a)
def cycle_type(p):
    unseen=set(I)
    sizes=[]
    while unseen:
        j=next(iter(unseen))
        n=0
        while j in unseen:
            unseen.remove(j)
            n+=1
            j=p[j]
        sizes.append(n)
    return tuple(sorted(sizes))
def closure(gens):
    seen={I}
    queue=[I]
    for p in queue:
        for op in gens:
            q=compose(op,p)
            if q not in seen: queue.append(q)
            seen.add(q)
    return seen
def rank(xs):
    rows=[0]*8
    count=0
    for x in xs:
        while x:
            i=x.bit_length()
            if rows[i]:
                x^=rows[i]
            else:
                rows[i]=x
                count+=1
                break
    return count
def orbit(linear_map,v):
    out=[]
    while v not in out:
        out.append(v)
        v=linear_map[v]
    return out
def span(xs):
    W={0}
    for x in xs:
        W.update([w^x for w in W])
    return W
def full_check(gens):
    maps=[{v:apply(g,v) for v in V} for g in gens]
    depths=Counter()
    for v in nonzero:
        layer={v}
        steps=0
        while rank(layer)<6:
            extra={g[x] for x in layer for g in maps}-layer
            assert extra
            layer |= extra
            steps+=1
        depths[steps]+=1
    return sorted(depths.items())

def main():
    assert len(V)==64 and rank(V)==6
    assert all(dot(v,v)==0 for v in V)
    assert len({tuple(dot(v,u) for u in V) for v in V})==64
    S=[swap(i) for i in range(6)]
    A=[compose(S[i],S[i+1]) for i in range(5)]
    for i,g in enumerate(S):
        q=3<<i
        assert all(apply(g,v)==v^(q*dot(v,q)) for v in V)
    assert all(cycle_type(g)==(1,1,1,1,3) for g in A)
    sp=closure(S)
    alt=closure(A)
    assert sp==set(permutations(I)) and alt=={p for p in sp if len(cycle_type(p))%2}
    for gs,G in [(S,sp),(A,alt)]:
        print('generators',len(gs),'group',len(G),'all 63 vectors span, depths:counts',full_check(gs))
    r=(1,2,3,4,5,6,0)
    action={v:apply(r,v) for v in V}
    U,W=[span(orbit(action,v)) for v in (29,23)]
    assert len(U)==len(W)==8 and U&W=={0} and U|W<=set(V)
    assert all(dot(a,b)==0 for L in (U,W) for a,b in product(L,repeat=2))
    assert all(weight(x)==4 for x in (U|W)-{0})
    print('standard 7-cycle, invariant 3-spaces',sorted(U),sorted(W))
    histogram=Counter()
    success={v:set() for v in nonzero}
    for p in permutations(I):
        typ=cycle_type(p)
        move={v:apply(p,v) for v in V}
        dims=Counter()
        for v in nonzero:
            o=orbit(move,v)
            d=rank(o)
            assert d==rank(o[:6])
            dims[d]+=1
            if d==6: success[v].add(p)
        assert dims[6]<63
        if typ==(7,):
            assert dims=={3:14,6:49}
        else:
            assert dims[1]>0
        hist=tuple(dims[i] for i in range(1,7))
        histogram[typ,hist]+=1
    assert sum(histogram.values())==5040 and len(histogram)==15
    assert all(any(cycle_type(p)==(7,) for p in success[v]) for v in nonzero)
    print('cycle type | count | numbers of nonzero probes by orbit rank 1..6')
    for (typ,hist),count in sorted(histogram.items()):
        print(''.join(map(str,typ)), count, *hist)
    print('number of successful words per probe (all S7, A7, seven-cycles)')
    for w in (2,4,6):
        a={(len(s),len(s&alt),sum(cycle_type(p)==(7,) for p in s))
           for v,s in success.items() if weight(v)==w}
        assert len(a)==1
        print('weight',w,'counts',next(iter(a)))
    # Rank-six success means all 64 starting states have different traces.
    for v in nonzero:
        x=v
        seq=[]
        for _ in range(6):
            seq.append(x)
            x=action[x]
        profiles={tuple(dot(x,y) for x in seq) for y in V}
        assert len(profiles)==(8 if v in U|W else 64)
    print('PASS no irreducible single word, every probe succeeds for some seven-cycle.')
if __name__=='__main__':
    if not __debug__: raise SystemExit("Run without -O")
    main()

"""Complete integer marginals on indexed finite ports. Sparse Counters, zero cells omitted."""
from collections import Counter, defaultdict
from itertools import combinations,product,permutations

def sets(ids,d):
    for i in range(min(d,len(ids))+1):
        yield from combinations(ids,i)

def project(rows,indices):
    out=Counter()
    for x,m in rows.items():
        out[tuple(x[i] for i in indices)]+=m
    return out

def tables(rows,n,d):
    return {s:project(rows,s) for s in sets(tuple(range(n)),d)}

def validate(t,n,d):
    assert set(t)==set(sets(tuple(range(n)),d))
    for s,c in t.items():
        assert all(len(x)==len(s) and type(m)==int and m>0 for x,m in c.items())
        for i in range(len(s)):
            assert project(c,[j for j in range(len(s)) if i!=j])==t[s[:i]+s[i+1:]]
    return t[()][()]

def pin(t,n,d,i,a):
    c={}
    for s in sets(tuple(range(n-1)),d-1):
        inds=tuple(j+(j>=i) for j in s)
        u=tuple(sorted(inds+(i,)))
        b=u.index(i)
        c[s]=Counter({x[:b]+x[b+1:]:v for x,v in t[u].items() if x[b]==a})
    return c

def varied(t,n):
    return min(((v,i,a) for i in range(n) if len(t[i,])>1
                for (a,),v in t[i,].items()),default=None)

def insert(x,i,a):
    return x[:i]+(a,)+x[i:]

def reconstruct(t,n,d):
    """None certifies incompatibility under the uniqueness bound."""
    k=validate(t,n,d)
    if n<=d:
        return t[tuple(range(n))]
    if not k:
        return Counter()
    if k>=2**d:
        raise ValueError('outside uniqueness guarantee')
    c=Counter()
    while k:
        pick=varied(t,n)
        if pick is None:
            c[tuple(next(iter(t[i,]))[0] for i in range(n))]+=k
            break
        m,i,a=pick
        u=reconstruct(pin(t,n,d,i,a),n-1,d-1)
        if u is None:
            return None
        block=Counter({insert(x,i,a):b for x,b in u.items()})
        b=tables(block,n,d)
        if any(b[s]-t[s] for s in b):
            return None
        t={s:t[s]-b[s] for s in b}
        c.update(block)
        k-=m
    return c

def witness(t,n,d,r):
    k=validate(t,n,d)
    if not k or r>d:
        raise ValueError('need positive total and coverage')
    if n<=d or k<d:
        return next(iter(reconstruct(t,n,d)))
    pick=varied(t,n)
    if pick is None:
        return tuple(next(iter(t[i,]))[0] for i in range(n))
    if r==d:
        raise ValueError('minority test inconclusive')
    _,i,a=pick
    return insert(witness(pin(t,n,d,i,a),n-1,d-1,r),i,a)

def join(left,right,il,ir):
    """Two full bags on either side. Return transport arcs and local switch status."""
    def index(c,inds):
        out=defaultdict(list)
        for x,m in sorted(c.items()):
            out[tuple(x[j] for j in inds)].append([x,m])
        return out
    a,b=index(left,il),index(right,ir)
    if a.keys()!=b.keys():
        raise ValueError('missing shared cell')
    arcs=Counter()
    switch=False
    for k,p in a.items():
        q=b[k]
        switch |= min(len(p),len(q))>=2
        while p and q:
            m=min(p[-1][1],q[-1][1])
            arcs[p[-1][0],q[-1][0]]+=m
            for v in [p,q]:
                v[-1][1]-=m
                if not v[-1][1]:
                    v.pop()
        if p or q:
            raise ValueError('different shared counts')
    return arcs,switch

def exists(t,n,d,alphabet):
    return any(all(tuple(x[i] for i in s) in t[s] for s in t)
               for x in product(range(alphabet),repeat=n))

if __name__=='__main__':
    for d in range(2,9):
        n=d+1
        t={s:Counter({x:1 for x in product(range(2),repeat=d) if sum(x)==1})
           for s in combinations(range(n),d)}
        for s in sets(tuple(range(n)),d-1):
            t[s]=Counter({tuple(int(j==i) for j in s):1 for i in s})
            t[s][(0,)*len(s)]=d-len(s)
        assert validate(t,n,d)==d and reconstruct(t,n,d) is None and not exists(t,n,d,2)
        odd,even=[Counter({x:1 for x in product(range(2),repeat=n) if sum(x)%2==p}) for p in [1,0]]
        assert tables(odd,n,d)==tables(even,n,d) and not odd&even
        odd.pop(next(iter(odd)))
        assert reconstruct(tables(odd,n,d),n,d)==odd
    print('Nonextension at k=d, parity tie at 2^d, unique reconstruction at 2^d-1 for d=2..8')
    for n,d,q,pop in [(4,3,3,Counter(permutations(range(3)))),
                      (5,4,2,Counter(x for x in product(range(2),repeat=4) if sum(x)==2))]:
        local=tables(pop,d,d)
        t={s:local[tuple(range(len(s)))] for s in sets(tuple(range(n)),d)}
        assert validate(t,n,d)==6 and not exists({s:v for s,v in t.items() if len(s)<d},n,d-1,q)
        assert reconstruct(t,n,d) is None
        print('No arity',d-1,'witness at depth',d,'and k=6, alphabet',q,'ports',n)
    for k in [*range(1,10),23,47,95]:
        c=Counter(tuple((i>>j)&1 for j in range(8)) for i in range(k))
        t=tables(c,8,7)
        x=witness(t,8,7,3) if k<48 else next(iter(reconstruct(t,8,7)))
        assert all(tuple(x[j] for j in s) in t[s] for s in sets(tuple(range(8)),3))
    print('12 positive controls at d=7, through k=47 via minority test')
    c=Counter({(0,0):1,(0,1):1})
    a,s=join(c,c,[0],[0])
    assert s and sum(a.values())==2
    b,s=join(Counter({(0,0):2}),c,[0],[0])
    assert not s and sum(b.values())==2
    print('Shared count 2 with and without switch. Independent product count 4')

def pair_witness(t,n,d):
    """A word with all pairs in support. No claim to match frequencies."""
    k=validate(t,n,d)
    if d<2 or k==0:
        raise ValueError("need pair coverage and positive total")
    if n<=d:
        return next(iter(t[tuple(range(n))]))
    if d==2:
        return witness(t,n,d,2)
    for i in range(n):
        if len(t[i,])>=3:
            a,=min(t[i,],key=t[i,].get)
            small=pin(t,n,d,i,a)
            return insert(pair_witness(small,n-1,d-1),i,a)
    x=[]
    for i in range(n):
        ok={a for (a,) in t[i,]}
        for j,v in enumerate(x):
            ok&={b for a,b in t[j,i] if a==v}
        assert ok
        x.append(min(ok))
    return tuple(x)


if __name__=='__main__':
    # Positive controls. The first uses up all spare depth. The second
    # gives every port exactly two values without assuming joint balance.
    for d in range(3,7):
        n=d+1
        k=2*3**(d-2)-1
        for base in [3,2]:
            c=Counter(tuple((i//base**j)%base for j in range(n)) for i in range(k))
            local=tables(c,n,d)
            x=pair_witness(local,n,d)
            assert all((x[i],x[j]) in local[i,j] for i,j in combinations(range(n),2))
        bad=Counter(permutations(range(d)))
        subsets=tables(bad,d,d)
        local={s:subsets[tuple(range(len(s)))] for s in sets(tuple(range(n)),d)}
        assert validate(local,n,d)==len(bad)
        assert all(set(local[i,j])==set(permutations(range(d),2))
                   for i,j in combinations(range(n),2))
        # All pairs must differ on d+1 ports, but only d colours exist.
        print('Pairs depth',d,'constructed at',k,'permutation obstruction at',len(bad))
    # Triple tables on four ports have one 1 per triple. No full population,
    # yet the greedy branch constructs a pair-supported word.
    t={s:Counter({tuple(int(i==j) for i in s):1 for j in s})
       for s in sets(tuple(range(4)),3)}
    for s in t:
        if len(s)<3:
            t[s][(0,)*len(s)]=3-len(s)
    assert reconstruct(t,4,3) is None and pair_witness(t,4,3)==(0,0,0,0)
    print('Binary completion from inconsistent triples passed')

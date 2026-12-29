"""Construct the least extension from the old multiplication table."""
from itertools import product
from pathlib import Path

def span(rows):
    W={0}
    for r in rows:
        if r not in W:
            W |= {x^r for x in W}
    return W

def mask(indices):
    return sum(1<<i for i in indices)

def certify(states,one,mul,view,sources,name):
    n=len(states)
    S=range(n)
    e=states.index(one)
    T=[[states.index(mul(x,y)) for y in states] for x in states]
    assert all(T[x][e]==x==T[e][x] for x in S)
    assert all(T[T[x][y]][z]==T[x][T[y][z]] for x,y,z in product(S,repeat=3))
    B=[mask(t for t in S if view(states[T[x][t]])) for x in S]
    assert all(not (B[x]>>x&1) for x in S) and len(set(B))==n
    assert all((B[x]>>y&1)==(B[y]>>x&1) for x in S for y in S)
    J=[{T[T[a][x]][b] for a in S for b in S} for x in S]
    req=set()
    for y in sources:
        I=set(T[y])
        if I!=J[y]: return 'not two-sided'
        outside=set(S)-I
        for a in outside:
            if not any(J[b]<J[a] for b in outside):
                req.add(mask(x for x in S if a in J[x]))
    L=sorted(req)
    for b in L:
        if any((b>>T[x][z]&1)!=(b>>x & b>>z & 1) for x in S for z in S):
            return 'not multiplicative'
    b=[mask(i for i,r in enumerate(L) if r>>x&1) for x in S]
    for y in sources:
        assert set(T[y])=={x for x in S if not b[x]&~b[y]}
    old=span(B)
    h=sum(r not in old for r in L)
    # Compute all words with toggles, including those that become equivalent.
    words=list(product(S,range(1<<len(L))))
    def read(x,u):
        return view(states[x]) ^ ((b[x]&u).bit_count()%2)
    rows={(x,u):mask(t for t,(z,v) in enumerate(words) if read(T[x][z],u^v))
          for x,u in words}
    def key(x,u):
        r=B[x]
        for i,t in enumerate(L):
            if (u&b[x])>>i&1: r ^= t
        return r,b[x]
    K={key(*a):r for a,r in rows.items()}
    assert len(set(rows.values()))==len(K)
    assert all(K[key(*a)]==r for a,r in rows.items())
    assert len(span(rows.values()))==len(old)<<(2*h)
    for i,r in enumerate(L):
        assert {rows[x,u]^rows[x,u^(1<<i)] for x,u in words}-{0}=={rows[e,0]^rows[e,1<<i]}
    for y in sources:
        actual={rows[T[y][x],u] for x,u in words}
        assert actual=={rows[x,u] for x,u in words if not b[x]&~b[y]}
        assert set(T[y])=={x for x in S if rows[x,0] in actual}
    def live(universe,edges):
        r=set(universe)
        while True:
            q={a for a in r if (edges[a]&r)-{a}}
            if q==r:return q
            r=q
    oldlive=live(S,[set(t) for t in T])
    extlive=live(rows.values(),{rows[x,u]:{rows[T[x][z],u^v] for z,v in words} for x,u in words})
    for y in sources:
        if all(B[T[x][y]] for x in oldlive):
            kept=all(rows[T[x][y],u] for x,u in words if rows[x,u] in extlive)
            assert kept==all(b[x]==0 for x in S if not B[T[x][y]])
    if name:
        print(name,'bits',len(L),'outside span',h,'states',n,'->',len(K),
              'rank',len(old).bit_length()-1,'->',len(old).bit_length()-1+2*h)
    if name=='stack':
        cases=list(K)
        u=1
        data={'past':[int(key(e,0)==d) for d in cases],
              'inside':[int(bits==0) for _,bits in cases],
              'now':[r>>e&1 for r,_ in cases],
              'after':[(r>>e&1)^(bits&u) for r,bits in cases]}
        data.pop('past')
        for label,table in data.items():
            assert 'read '+label+' = ['+','.join(map(str,table))+']' in Path('Stack.obl').read_text()
    return (len(L),h,len(K))

def polynomial(a,b):
    return ((a*(b&1))^(a*(b&2))^(a*(b&4))^(a*(b&8)))&15

def stack(a,b):
    if a==8 or b==8:return 8
    if (a>=6)!=(b>=6):return max(a,b)
    if a>=6:return 6+(a^b)
    return ((a//2+b//2)%3)*2+((a^b)&1)

def display(x):
    return int((x&1) and x>=2)

if __name__=='__main__':
    S=[0,1,2,4,5,8,10]
    assert certify(S,1,polynomial,lambda a:a>>3,[2],'polynomial')==(1,0,9)
    assert certify(S,1,polynomial,lambda a:a>>3,[3],None)=='not multiplicative'
    assert certify(list(range(9)),0,stack,display,[6],'stack')==(1,1,15)
    # Independent defects in both factors, then overlapping source requests.
    states=list(product(range(9),repeat=2))
    mul=lambda a,b:tuple(map(stack,a,b))
    view=lambda a:display(a[0])^display(a[1])
    assert certify(states,(0,0),mul,view,[6,54,60],'product')==(2,2,225)

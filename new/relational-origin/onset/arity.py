"""Local preservation test. No specified target, reply or return time."""
from diamond import *
from operator import xor
def support(z):
    masks=[mask for mask in range(1,16)if reduce(xor,[v for i,(v,s) in enumerate(z)if mask>>i&1])==0]
    m,=masks
    return m
def tracks(z,n,hold=True,cap=1):
    def visit(path,w):
        if len(w)==n:
            yield w
            return
        x=path[-1]
        for p in orders:
            y=step(x,p)
            if y==x or (hold and support(y).bit_count()!=3):continue
            if len({s for s in path+[y] if table(y)==table(s)})>cap:continue
            yield from visit(path+[y],w+[p])
    return list(visit([z],[]))
def inspect(bank):
    z=seed(bank)
    for x in trace(z,win)[:-1]:
        costs=Counter()
        for p in orders:
            y=step(x,p)
            if y!=x:
                i,j=p;m=support(x)
                assert support(y)==(m^(((m>>j)&1)<<i))
                costs[support(y).bit_count()]+=1
        assert costs=={2:6,3:2,4:2}
    for n in range(1,11):
        w=tracks(z,n)
        assert len(w)==(2 if n<=2 else 1)
        if n>=3:assert w==[(win*4)[:n]]
        if n<=3:print(bank,'viable at depth',n,[[edge(*p)for p in v]for v in w])
    assert len(tracks(z,3,cap=2))==8
    for p in [(0,3),(2,3)]:
        assert [p]*4 in tracks(z,4,cap=2)
    # Drop arity even while keeping all four grades distinct.
    alt=[(0,3),(3,0)]*3
    states=trace(z,alt)
    assert states[0]==states[-1]and len(set(map(table,states)))==6
    assert all(len({v for v,_ in s})==4 for s in states)
    print(bank,'no arity, exact alternative',' '.join(map(lambda p:edge(*p),alt)),[support(x).bit_count() for x in states])
    # Any one local step or a positive product evaluated in the two current factors.
    for g in range(256):
        a,b,c,t=z;t=(g,t[1])
        for r in (0,1):
            x=t
            for s,d in [(a,0),(b,r),(a,1)]:
                if dot(x,s):x=mul(x,s,d)
            assert x==(mul(t,c,r)if dot(t,c)else t)
    # All three possible final edges of the identical signed triangle after one step.
    tri=step(z,(0,3));tri=(tri[0],tri[1],tri[3])
    assert all(dot(tri[i],tri[j])for i,j in itertools.combinations(range(3),2))
    made=set()
    for p in itertools.permutations(range(3),2):
        v=step(tri,p,True)
        assert step(v,p)==tri
        made.add(tuple((i,j)for i,j in itertools.combinations(range(3),2)if not dot(v[i],v[j])))
    assert len(made)==3
    print(bank,'six predecessor hits, three possible births, identical signed triangle')

for bank in ROSTER:inspect(bank)

"""Least universal summary of exact joint transfer for independent choice and serial composition."""
from cut import *
from math import comb

# A pair (Z,blocks) consists of disjoint bitmasks. The empty family is None.
def make(z,blocks):
    return z,tuple(sorted(k for k in blocks if k))
def trace(n,path):
    # Every footprint is interpreted by the actual ports consumed at a single step.
    used=again=0
    for e in path:again|=e&used;used|=e
    return make(((1<<n)-1)^used,[e&~again for e in path])
def alternative(x,y):
    if x is None:return y
    if y is None:return x
    a,b=x;c,d=y
    return make(a&c,[p&q for p in b for q in d])
def serial(x,y):
    if x is None or y is None:return None
    a,b=x;c,d=y
    return make(a&c,[p&c for p in b]+[q&a for q in d])
def exact(s,u):return s is not None and any(u&p==u for p in s[1])
def direct(paths,u):
    return bool(paths) and all([m&u for m in p if m&u]==[u]for p in paths)
def partitions(m):
    if not m:
        yield ()
    else:
        bit=m&-m
        for p in partitions(m^bit):
            yield (bit,)+p
            for i,q in enumerate(p):yield p[:i]+(q+bit,)+p[i+1:]
def summaries(n):
    for z in range(1<<n):
        for u in range(1<<n):
            if z&u:continue
            for p in partitions(u):yield make(z,p)
def realize(n,s):
    z,p=s;h=((1<<n)-1)^z^sum(p)
    return p+((h,h)if h else ())
def check():
    bell=[1];rows=[]
    for n in range(1,11):
        bell.append(sum(comb(n-1,i)*bell[i]for i in range(n)))
        count=sum(comb(n,i)*bell[i]*2**(n-i) for i in range(n+1))
        rows.append([n,count+1,count.bit_length()])
        if n>6:continue
        codes=set();U=[1<<i for i in range(n)]
        probes=U+[a+b for a,b in combinations(U,2)]
        for s in summaries(n):
            v=realize(n,s)
            assert trace(n,v)==s
            codes.add(tuple(direct([v],u)for u in probes)+tuple(direct([v+(u,)],u)for u in U))
        assert len(codes)==count
    print('Legs, classes including infeasible, exact bits',rows)
    n=4;D=list(summaries(n));assert len(D)==151
    W=[realize(n,x)for x in D]
    for i,x in enumerate(D):
        for j,y in enumerate(D):
            assert serial(x,y)==trace(n,W[i]+W[j])
            z=alternative(x,y)
            assert all(exact(z,u)==direct([W[i],W[j]],u)for u in range(1,16))
    print('All 22801 pairs of feasible four-leg classes. Independent constructions and 15 queries each.')
    # Boundary correlations must be retained. Exactly one hit in either branch.
    a,b=trace(1,()),trace(1,(1,))
    assert exact(alternative(serial(a,b),serial(b,a)),1)
    assert not exact(serial(alternative(a,b),alternative(b,a)),1)
    return rows
if __name__=='__main__':check()

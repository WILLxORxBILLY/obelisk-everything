#!/usr/bin/env python3
"""Exact small binary anomaly census and all-size counting bounds, Core XXIV."""
from math import comb
from collections import Counter
def subspaces(d):
    N=1<<d; seen={1};todo=[1]
    for m in todo:
        for v in range(1,N):
            if not m>>v&1:
                z=m
                for u in range(N):
                    if m>>u&1:z|=1<<(u^v)
                if z not in seen: seen.add(z);todo.append(z)
    return sorted(((m,m.bit_count().bit_length()-1) for m in todo),key=lambda z:-z[1])
def census(d):
    N=1<<d;spaces=subspaces(d)
    mons=[sum(1<<x for x in range(N) if x&s==s) for s in range(1,N) if s.bit_count()<=3]
    vals={}
    for c in range(1<<len(mons)):
        f=0
        for i,m in enumerate(mons):
            if c>>i&1:f^=m
        vals[f]=next(k for z,k in spaces if z&f==0)
    H=(1<<(N//2))-1
    residual=[sum(1<<x for x in range(N) if x>>(d-1)&1 and ((x&b).bit_count()&1)) for b in range(N)]
    for f in vals:
        a=next(k for z,k in spaces if z&f==0 and z&~H==0)
        assert all(a<=vals[f^g]<=a+1 for g in residual)
    print(d,len(vals),len(spaces),dict(sorted(Counter(vals.values()).items())))
def gaussian(n,k):
    a=b=1
    for i in range(k):
        a*=2**(n-i)-1;b*=2**(k-i)-1
    assert a%b==0
    return a//b
def h(r):return (r**3+5*r)//6
def bounds(k):
    r=0
    while k>3+3*r+comb(r,2):r+=1
    j=1
    while j<=k and gaussian(k,j)>=2**h(j):j+=1
    return r,j-1
for d in range(1,5):census(d)
for k in [4,8,16,24,32,48,64,128]: print('bound',k,bounds(k))
assert bounds(16)==(4,7)

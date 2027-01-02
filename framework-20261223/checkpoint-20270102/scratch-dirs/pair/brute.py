# brute force: lines = sequences of one-sided steps ('L',a)/('R',b) with sums I,J; chiral pair clock from the framework session
import math, itertools
from functools import lru_cache
def comps(n):
    if n==0: yield (); return
    for k in range(1,n+1):
        for rest in comps(n-k): yield (k,)+rest
def lines(I,J):
    # all interleavings of compositions: generate sequences of steps directly
    def rec(i,j):
        if i==0 and j==0: yield (); return
        for a in range(1,i+1):
            for r in rec(i-a,j): yield (('L',a),)+r
        for b in range(1,j+1):
            for r in rec(i,j-b): yield (('R',b),)+r
    yield from rec(I,J)
def val(s):
    v=sum(x[1] for x in s)
    for p,q in zip(s,s[1:]):
        v+= (2*math.sqrt(p[1]*q[1])-p[1]-q[1]) if (p[0]=='L' and q[0]=='R') else -(p[1]+q[1])
    f,l=s[0],s[-1]
    v+= 0 if f[0]=='L' else -f[1]          # e(first)
    v+= 0 if l[0]=='R' else -l[1]          # e'(last)
    return v
bad=0
for I in range(0,7):
    for J in range(0,7):
        if I==J==0: continue
        M=max(val(s) for s in lines(I,J))
        if abs(M-2*math.sqrt(I*J))>1e-9: bad+=1; print("BAD",I,J,M)
print("checked I,J<=6; bad =",bad)

"""Exhaust all parity weight pairs near the uniform theorem's sufficient bound."""
from math import log,ceil
from fibers import best
for q in range(3,7):
    l=ceil(12*q*log(2*q))
    for m,n in [(l,l),(l,l+1),(l+1,l+1)]:
        z,pairs=best(m,n,q)
        assert pairs==([(m,n)] if q%2==0 and m%2==n%2 else [(0,0)])
        print(q,m,n,pairs,len(str(z)))

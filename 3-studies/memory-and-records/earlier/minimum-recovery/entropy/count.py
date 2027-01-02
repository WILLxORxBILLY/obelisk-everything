"""Enumerate relational records at small sizes. Compute depth using only integers."""
from math import comb, log2
from itertools import combinations

def patterns(n,k):
    return comb(n,k)//(2 if n==2*k else 1)

for n in range(1,15):
    for k in range(n+1):
        # Every pair comparison is recovered from comparison to index 0.
        records={tuple((0 in places) != (j in places) for j in range(1,n))
                 for places in combinations(range(n),k)}
        assert len(records)==patterns(n,k)
print("All 119 sizes and count pairs through n=14 agree.")
print("N   count   bits   bits/position   H    gap")
for n in (4,16,64,256,1024,4096,16384):
    k=n//4
    m=patterns(n,k)
    d=(m-1).bit_length()
    p=k/n
    h= -p*log2(p)-(1-p)*log2(1-p)
    assert 2**(d-1)<m<=2**d
    assert n*h-log2(n+1)-1<=d<=n*h+1
    print(n,k,d,f"{d/n:.8f} {h:.8f} {h-d/n:.8f}")

"""Independent direct evaluation of the k−1 construction on complete graph banks."""
from itertools import combinations,product

def labels(k):
    if k==2:
        return list(product((1,2,3),(1,2)))+[(0,3)]
    return [u+(1,) for u in product((1,2,3),repeat=k-1)]+[
        u+(t,) for u in labels(k-1) for t in (2,3)]

def gates(i,j):
    # X and Y are the coordinate readings of the label. Product wires
    # are corrected by XOR of the singleton product readings.
    d=[]
    for x,y in zip(i,j):
        X,Y=(x^y)&1,(x^y)>>1
        z=(X^(d[0] if d else 0))&Y
        d.append(z^(x==3)^(y==3))
    return tuple(a^d[0] for a in d[1:])

for k in range(2,7):
    W=labels(k)
    n=len(W)
    assert len(set(W))==n==3**k-2**(k-1)
    zero=(0,)*k
    assert not any(gates(zero,zero))
    assert all(not any(gates(u,zero)) for u in W)
    assert all(any(gates(u,v)) for u,v in combinations(W,2))
    print(k,'products',k-1,'bits',n,'singletons',n*(n-1)//2,'edges')

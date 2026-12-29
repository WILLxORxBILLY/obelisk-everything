"""Recover every ordered word in dimension four up to intrinsic isometry.
Only support cardinalities are given to the reconstruction routine."""
from itertools import product
from collections import Counter
import sys

if not __debug__:
    raise RuntimeError('Run with assertions')
print('Python',sys.version.split()[0])
V=range(16)
B=[[((((x>>1)&y)^((y>>1)&x))&5).bit_count()%2 for y in V] for x in V]
T=[[x*B[x][y]^y for y in V] for x in V]
rows=[sum(B[a][t]<<t for t in V) for a in V]

def observe(w):
    vec=list(V)
    ys=[]
    for a in reversed(w):
        ys.append(sum(B[a][x]<<i for i,x in enumerate(vec)))
        vec=[T[a][x] for x in vec]
    return ys[::-1]

def sweep(w):
    n=len(w)
    records=[]
    v=list(w)
    values=observe(v)
    for i in range(n):
        for p in range(n-i-1):
            a,c=v[p:p+2]
            v[p:p+2]=T[a][c],a
            r=values[p]
            values=observe(v)
            t=values[p+1]
            # Two binary linear forms have joint support four
            # exactly when both are nonzero and distinct.
            records.append(4 if r and t and r!=t else 2 if r or t else 1)
    values.reverse()
    assert values==[rows[a] for a in w]
    return records,values

def recover(n,cards,capacity):
    it=iter(cards)
    b=[[0]*n for _ in range(n)]
    for i in range(n):
        for j in range(i+1,n):
            b[i][j]=b[j][i]=int(next(it)==4)
    basis=[]
    for i in range(n):
        if capacity(basis+[i])>2**len(basis):
            basis.append(i)
    labels=[]
    for i in range(n):
        if i in basis:labels.append(1<<basis.index(i))
        else:
            u=0
            for t,j in enumerate(basis):
                if capacity([k for k in basis if k!=j]+[i])==2**len(basis):
                    u|=1<<t
            labels.append(u)
    return basis,b,labels

for n in range(1,5):
    counts=Counter()
    for w in product(V,repeat=n):
        cards,final=sweep(w)
        def capacity(indices):
            # Bit masks mark cases. Split current cells by each reading.
            cells=[(1<<16)-1]
            for i in indices:
                r=final[i]
                cells=[v for c in cells for v in (c&r,c&~r) if v]
            return len(cells)
        basis,b,z=recover(n,cards,capacity)
        assert b==[[B[x][y] for y in w] for x in w]
        span=[0]
        for j in basis:
            span.extend([x^w[j] for x in span])
        assert len(set(span))==len(span) and [span[i] for i in z]==list(w)
        counts[len(basis)]+=1
    print('Length',n,'all',16**n,'words, rank distribution',dict(sorted(counts.items())))

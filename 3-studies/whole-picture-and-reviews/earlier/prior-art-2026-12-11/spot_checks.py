"""Run with Python 3.8+ for finite checks of two inferred formula families."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb, prod

def odd(k):
    return prod(range(1,k+1,2))

def pxp(n):
    # H flips one site, subject to no neighboring occupied sites.
    masks = [x for x in range(1<<n) if x & (x<<1)==0]
    idx = {x:i for i,x in enumerate(masks)}
    nbr = [[idx[y] for i in range(n) if (y:=x^(1<<i)) in idx] for x in masks]
    def walks(start):
        w = [[int(x==start) for x in masks]]
        for _ in range(2*n+1):
            v=w[-1]
            w.append([sum(v[i] for i in adj) for adj in nbr])
        return w
    a,b = walks(0), walks(1)
    take = [idx[x] for x in masks if x < 1<<(n-1)]
    def entry(j):
        return sum((-1)**k*comb(j,k)*sum(a[j-k][i]*b[k][i] for i in take) for k in range(j+1))
    assert all(entry(j)==0 for j in range(2*n-1))
    lead,nxt = entry(2*n-1),entry(2*n+1)
    assert lead==-odd(2*n-1)
    assert nxt==-Fraction(odd(2*n+1),12)*(3*n*n+2*n+11-3*sum(Fraction(1,2*r-1) for r in range(1,n)))
    print('PXP',n,lead,nxt)

def parity(n,q):
    # Enumerate row labels modulo renaming. Collect tables before computing parities.
    tables=set()
    for rows in [(0,0,0),(0,0,1),(0,1,0),(0,1,1),(0,1,2)]:
        cols={sum((x!=y)<<i for i,x in enumerate(rows)) for y in range(q)}
        for t in product(cols,repeat=n):
            tables.add(t)
    counts=Counter()
    for t in tables:
        r=c=0
        for col in t:
            r ^= col
            c = 2*c + bin(col).count("1")%2
        counts[r,c]+=1
    best=max(counts.values())
    winners=sum(v==best for v in counts.values())
    assert best==max(3*2**(n-1)-2,1+(3**n+3*(-1)**n)//4)
    assert winners==({1:8,2:4,3:1,4:2}.get(n,4 if n%2 else 1))
    print('K3,n',n,q,best,winners)

if __name__=='__main__':
    for n in range(1,15): pxp(n)
    for n in range(1,10):
        for q in (3,4): parity(n,q)

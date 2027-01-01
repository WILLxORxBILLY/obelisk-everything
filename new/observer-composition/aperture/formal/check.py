"""Full finite receiver checks. Independent of any signs or gate simulator."""
from collections import Counter
from itertools import product

def H(x, y, n):
    return ((x+y)%n, (x-y)%n)

def lift(x,y,n):
    assert n%2==0
    t=(x-y)%(n+1)
    return (y if t<=n//2 else x), t

def solve(p,r,n):
    if r<=n//2:return ((p+r)%(n+1),p)
    return (p,(p-r)%(n+1))

def census(n):
    assert n%2==0 and n&(n-1)==0
    xor=Counter()
    cyclic=Counter()
    wide=Counter()
    for x,y in product(range(n),repeat=2):
        xor[x^y,x^y]+=1
        assert x^(x^y)==y
        p,r=H(x,y,n)
        assert (p,(-r)%n)==H(y,x,n) and (r==0)==(x==y)
        cyclic[p,r]+=1
        x0=((p+r)%n)//2
        assert x0+(n//2 if x>=n//2 else 0)==x and (p-x)%n==y
        p,r=lift(x,y,n)
        assert (p,(-r)%(n+1))==lift(y,x,n) and (r==0)==(x==y)
        wide[p,r]+=1
        assert solve(p,r,n)==(x,y)
    assert (len(xor),set(xor.values()))==(n,{n})
    assert (len(cyclic),set(cyclic.values()))==(n*n//2,{2})
    assert (len(wide),set(wide.values()))==(n*n,{1})
    rows=Counter(p for p,r in wide)
    assert len(rows)==n and Counter(rows.values())=={n-1:n//2,n+1:n//2} and rows[0]==n+1
    assert all(s%2 for s in rows.values())
    print(f'n={n} | attained output pairs / joint preimage sizes | XOR {len(xor)}/{n}, cyclic {len(cyclic)}/2, widened {len(wide)}/1')

def odd(n):
    assert n%2==1
    inv2=(n+1)//2
    cells=set()
    for x,y in product(range(n),repeat=2):
        p,r=H(x,y,n)
        assert (p,(-r)%n)==H(y,x,n) and (r==0)==(x==y)
        assert H((p*inv2)%n,(r*inv2)%n,n)==(x,y)
        cells.add((p,r))
    assert len(cells)==n*n
    print(f'n={n} | full bijection on {n*n} pairs, additive cyclic service')

if __name__=='__main__':
    assert __debug__
    for k in (2,4,8,16,32,64,128,256):census(k)
    for k in (3,5,255,257):odd(k)

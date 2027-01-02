"""Finite checks of the context and re-pairing formulas. Python 3, no packages."""
from collections import Counter
from itertools import product, combinations

def spread(n,mod):
    q = 1 << n
    def mul(a,b):
        y = 0
        while b:
            if b & 1: y ^= a
            b >>= 1
            a <<= 1
            if a >= q: a ^= mod
        return y
    def trace(a):
        r=0
        for _ in range(n):
            r ^= a
            a=mul(a,a)
        assert r in [0,1]
        return r
    def B(u,v):
        return trace(mul(u[0],v[1])^mul(u[1],v[0]))
    lines = [[(a,mul(a,t)) for a in range(q)] for t in range(q)]
    lines.append([(0,a) for a in range(q)])
    plane = list(product(range(q),repeat=2))
    assert Counter(z for L in lines for z in L[1:]) == Counter(plane[1:])
    for L in lines:
        assert not any(B(a,b) for a in L for b in L)
    # A context outputs the n bits against its basis. Check the raw joint
    # answer histograms, including both sides rather than just agreement.
    encoding = [[sum(B(L[1<<i],p)<<i for i in range(n)) for p in plane] for L in lines]
    for idx,p in enumerate(plane):
        assert sum(code[idx]==0 for code in encoding)==(q+1 if idx==0 else 1)
    profiles = []
    for L in lines:
        ds = [q*x+y for x,y in L[1:]]
        profiles.append([Counter((code[p],code[p^d]) for p in range(q*q) for d in ds)
                         for code in encoding])
    zero = [Counter((v,v) for v in code for _ in range(q-1)) for code in encoding]
    checked=0
    for k in range(1,q+1):
        for chosen in combinations(range(q+1),k):
            missing = next(i for i in range(q+1) if i not in chosen)
            for c in chosen:
                A = sum((profiles[i][c] for i in chosen),Counter())
                Btable = zero[c]+Counter({t:(k-1)*v for t,v in profiles[missing][c].items()})
                assert A == Btable
            checked+=1
    print('cells',n,'contexts',q+1,'nonempty proper menus',checked,'all joint histograms agree')

def relink(N):
    # Every true second column is obtained from the observed one by moving
    # the unequal entries. Equal sums and Hamming distance <= b are exact.
    masks=range(1<<N)
    pop=[bin(i).count('1') for i in masks]
    for b in range(N+1):
        best=0
        for y in masks:
            possible=[z for z in masks if pop[y]==pop[z] and pop[y^z]<=b]
            # Permutation symmetry lets x be an initial segment.
            for i in range(N+1):
                x=(1<<i)-1
                m=[pop[x&z] for z in possible]
                best=max(best,max(m)-min(m))
        assert best==min(N//2,2*(b//2)),(N,b,best)
    print('rows',N,'all relinking budgets 0 to',N,'verified')

for n,mod in [(1,3),(2,7),(3,11)]: spread(n,mod)
for N in range(1,10): relink(N)

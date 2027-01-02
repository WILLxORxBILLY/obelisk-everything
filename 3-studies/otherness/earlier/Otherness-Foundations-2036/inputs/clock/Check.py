"""Exact reciprocal-weight and majority certificates. Pure Python 3.9+."""
from fractions import Fraction as F
from collections import Counter
from math import comb

if not __debug__:
    raise RuntimeError("Turn assertions on.")


def summary(n,t):
    labels = [i for i in range(n) if (t >> i) & 1]
    L = len(labels)
    return sum(labels)+L//2


def exposure(n,j,p):
    s = n*n//2-j
    return [F(0)] + [(1-2*p)**(-2*max(0,summary(n,t)-s))
                     for t in range(1,1 << n)]


def walsh(v):
    a = v.copy()
    i = 1
    while i < len(v):
        for h in range(0,len(v),2*i):
            for t in range(h,h+i):
                a[t],a[t+i] = a[t]+a[t+i],a[t]-a[t+i]
        i *= 2
    return a


def check_laws(n,j,p):
    D = 1 << n
    w = exposure(n,j,p)
    H = sum(w)
    spectrum = walsh(w)
    for sig in [-1,1]:
        law = [(1+sig*x/H)/D for x in spectrum]
        assert min(law) >= 0 and sum(law) == 1 and law[0] == F(1+sig,D)
        moments = walsh(law)
        assert all(moments[t]/w[t] == sig/H for t in range(1,D))
    # Every pure difference has the stated mean after randomization.
    q = [x/H for x in w]
    g = walsh([F(0)]+[q[t]/w[t] for t in range(1,D)])
    assert g[0] == (D-1)/H and set(g[1:]) == {-1/H}
    return H


def decision(H, threshold=F(19,20)):
    """First odd trial count using directed integer intervals of width 10^-36 per step."""
    d = 1/H
    beta = (1-d*d)/4
    scale = 10**36
    lo = hi = scale
    lower = upper = scale
    target = (2*threshold-1)*scale / d
    i = 0
    while lower < target:
        assert upper < target, "precision too low"
        i += 1
        a, b = (4*i-2)*beta.numerator, i*beta.denominator
        lo = (lo*a)//b
        hi = (hi*a+b-1)//b
        before = upper
        lower += lo
        upper += hi
    if i == 0:
        return 1,F(1,2), (1+d)/2
    return 2*i+1, (1+d*before/scale)/2, (1+d*lower/scale)/2


def direct(H,N):
    q = (1+1/H)/2
    return sum(comb(N,i)*q**i*(1-q)**(N-i) for i in range(N//2+1,N+1))


if __name__ == '__main__':
    for h in [F(2),F(5,2),F(37,11)]:
        r,up,lo = decision(h,F(4,5))
        assert direct(h,r-2) <= up < F(4,5) <= lo <= direct(h,r)
    print('Directed majority recurrence passed direct rational checks.')
    count=0
    for n in (4,6,8,10,12):
        for j in range(n//2+1):
            for p in [F(0),F(1,40),F(1,10),F(3,20)]:
                check_laws(n,j,p)
                count+=1
    print('Exact opposing populations and all pure-difference laws verified in',count,'designs.')
    print('n=8, p=1/10, confidence=19/20, swap price 4, read price 1')
    print('j   H                  R        upper(S[R-2])     lower(S[R])        cost        h counts')
    rows = []
    for j in range(5):
        w=exposure(8,j,F(1,10))
        H=sum(w)
        R,up,lo = decision(H)
        assert up < F(19,20) <= lo
        C=2*(4*(32-j)+(4+j))*R
        rows.append((C,j,R))
        counts=Counter(max(0,summary(8,t)-32+j) for t in range(1,256))
        # The decimal bounds displayed are rounded OUTWARD.
        def show(q,up):
            s=10**13
            num=q.numerator*s
            v=(num+(q.denominator-1 if up else 0))//q.denominator
            return f'{v//s}.{v%s:013d}'
        print(f'{j}   {str(H):18s} {R}   {show(up,True)}   {show(lo,False)}   {C}   {dict(sorted(counts.items()))}')
    assert min(rows) == (45033156,2,178703)
    print('Unique winner',min(rows))
    print('All checks passed.')


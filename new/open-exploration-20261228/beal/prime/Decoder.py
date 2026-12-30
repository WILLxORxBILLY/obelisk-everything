"""Recover an odd candidate length from ordinary power means. No lists enter decode."""
from fractions import Fraction as Q
from math import comb, factorial, gcd
from itertools import combinations_with_replacement as multisets
from random import Random


def means(xs, J):
    return [Q(sum(x**j for x in xs), len(xs)) for j in range(1, J+1)]


def nu2(x):
    def val(n):
        return (n & -n).bit_length()-1
    assert x
    return val(x.numerator)-val(x.denominator)


def centre(M):
    R = [Q(1)] + list(map(Q, M))
    return [sum(comb(j,i)*R[i]*(-R[1])**(j-i) for i in range(j+1))
            for j in range(len(R))]


def trial(C, k):
    """Mean binomial coefficients of (x-mean)/2^k, from centred moments only."""
    mom = [c*Q(2)**(-k*j) for j,c in enumerate(C)]
    coeff = [1]
    B = [Q(1)]
    for i in range(len(C)-1):
        coeff = [a-i*b for a,b in zip([0]+coeff, coeff+[0])]
        B.append(sum(a*b for a,b in zip(coeff, mom))/factorial(i+1))
    return B


def reading(M):
    C = centre(M)
    J = len(M)
    assert J >= 2 and C[1] == 0 and C[2] >= 0
    if not C[2]:
        return None
    lo = min(nu2(c)//j for j,c in enumerate(C) if j and c)-J
    hi = (nu2(C[2])-1)//2+1
    def good(k):
        return all(b.denominator % 2 for b in trial(C,k))
    assert good(lo) and not good(hi)
    while hi-lo > 1:
        mid = (lo+hi)//2
        if good(mid):
            lo = mid
        else:
            hi = mid
    B = trial(C,lo)
    Z = sum((-2)**(j-1)*b for j,b in enumerate(B) if j)
    H = 2**J
    return lo, Z.numerator*pow(Z.denominator,-1,H) % H


def decode(M, n):
    """Promise: nonconstant length n or any allowed alternative. n is odd."""
    H = 2**len(M)
    assert n % 2 and n < H
    r = reading(M)
    if r is None:
        return False
    o = r[1]*n % H
    return 0 < o < n and o % 2 == 0


def allowed(n,m,J):
    H = 2**J
    assert 0 < m < H and 0 < n < H and n % 2 and J >= 2
    # For the odd candidate count a, the rival count must be
    # b = m*a/n (mod H). Test whether such a b could fit.
    return all(m*a*pow(n,-1,H)%H > m for a in range(2,n,2))


def box():
    total = 0
    for J in range(2,7):
        H = 2**J
        for n in range(3,H,2):
            for m in range(1,H):
                if gcd(n,m)==1 and n*m < H:
                    assert allowed(n,m,J)
                mixed = any((m*a-n*b)%H==0 and (a,b) not in ((0,0),(n,m))
                            for a in range(n+1) for b in range(m+1))
                assert allowed(n,m,J) != mixed
                total += 1
    print('binary count criteria checked',total)
    for n,J in [(3,4),(5,4),(7,6)]:
        candidates = [m for m in range(1,2**J) if allowed(n,m,J)]
        tests = 0
        for m in [n]+[r for r in candidates if r<=11]:
            for xs in multisets(range(5),m):
                assert decode(means(xs,J),n) == (m==n and xs[0]!=xs[-1])
                tests+=1
        print('odd candidate',n,'powers',J,'allowed rivals',candidates,'box tests',tests)


def random_checks():
    rng = Random(1221)
    for n,m,J in [(3,4,4),(5,11,4),(7,57,6),(7,22,6),(11,56,10),(13,256,12),(31,464,14)]:
        assert allowed(n,m,J)
        for L in (n,m):
            for i in range(24):
                shift = Q(rng.randrange(-1000,1000), rng.randrange(1,1000))
                scale = Q(2)**rng.randint(-50,50)/rng.randrange(1,30)
                if i%2:
                    t = 2**rng.randrange((L-1).bit_length())
                    xs = [2*int(j%9)+(j<t) for j in range(L)]
                else:
                    xs = [rng.randint(-64,64) for _ in range(L)]
                xs = [shift+scale*x for x in xs]
                M = means(xs,J)
                assert decode(M,n) == (L==n and len(set(xs))>1)
                if L==n and len(set(xs))>1:
                    k,r = reading(M)
                    s = min(nu2(x-M[0]) for x in xs if x!=M[0])
                    assert k == s and r*n % (2**J) == sum(nu2(x-M[0])==s for x in xs if x!=M[0])
        print('shifted/scaled',n,m,J,'48 tests')
    # Sharp limit of the unsquared statistic on even alternatives.
    A,B = [0,1,2,3,4], [0,2,2,4]
    assert means(A,3)==means(B,3) and not allowed(5,4,3)
    # Without the parity condition the statistic alone can fail even though
    # the prime theorem succeeds. Find a concrete false positive.
    for m in (4,6,7,8,9):
        if allowed(5,m,4):
            continue
        for xs in multisets(range(5),m):
            if decode(means(xs,4),5):
                print('outside parity promise, prime theorem still needed',xs)
                return
    raise AssertionError('missing outside-promise test')


if __name__=='__main__':
    box()
    random_checks()

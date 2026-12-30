"""Independent reconstruction of ordinary-moment certificates and the p-adic decoder."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement as multisets
from math import factorial, prod
from Decoder import centre, means


def vp(x,p):
    assert x
    def v(n):
        k = 0
        while n%p==0:
            n //= p
            k += 1
        return k
    return v(x.numerator)-v(x.denominator)


def prime_decode(M,p):
    """Test the length-p alternative from the p-1 means only."""
    assert len(M)==p-1 and p>=5
    C = centre(M)
    if not C[2]:
        return False
    V = {j:vp(C[j],p) for j in range(2,p) if C[j]}
    e = min(v//j for j,v in V.items())
    if all(v >= j*(e+1)-1 for j,v in V.items()):
        return True
    if len(V)!=p-2 or any(v!=e*j for j,v in V.items()):
        return False
    def unit(j):
        x = C[j]/Q(p)**(e*j)
        return x.numerator*pow(x.denominator,-1,p)%p
    s = unit(3)*pow(2*unit(2),-1,p)%p
    return all((unit(j)-(1-j)*s**j)%p==0 for j in V)


def original():
    for A,B,j in [([0,1,2,3,4],[0,2,2,4],4),
                  (list(range(1,8)),[1,1,2,2,2,4,4,4,4,4,6,6,6,7,7],6)]:
        a,b = means(A,j),means(B,j)
        assert a[:-1]==b[:-1]
        assert abs(a[-1]-b[-1])*len(A)*len(B)==factorial(j)
        assert prime_decode(a,j+1) and not prime_decode(b,j+1)
        print('lengths',len(A),len(B),'common',*a[:-1],'separate',a[-1],b[-1],'gap',abs(a[-1]-b[-1]))
    for k,A,B in [
        (2,[1,4,4,6],[2,3,2,8]),
        (3,[45,28],[49,36,36,25]),
        (7,[1899,1953,1957,2079,2117,2231,2241,2323],
           [1909,1919,2001,2037,2163,2187,2263,2321]),
        (8,[9,13,32,50,55,59,22,40,78,96,114,116],
           [10,11,29,39,48,57,26,64,72,100,110,118])]:
        a,b = means(A,k),means(B,k)
        assert prod(A)**len(B)==prod(B)**len(A)
        assert a[:-1]==b[:-1] and a[-1]!=b[-1]
        print('geometric mean tie',k,'lengths',len(A),len(B),'mean gap signed',a[-1]-b[-1])


def triangular():
    for p in (5,7,11,13,17,19,23,29,31):
        for s in range(1,p):
            w = [s*pow(r,-1,p)%p for r in range(1,p)]
            assert sorted(w)==list(range(1,p)) and sum(w)==p*(p-1)//2
            assert all(sum(c*r**j for r,c in enumerate(w,1))%p==0 for j in range(2,p))
    print('reciprocal weights and erased powers through prime 31')
    for p in (5,7):
        tests = 0
        for m in range(1,p*(p-1)//2):
            if m!=p and m%p==0:
                continue
            for xs in multisets(range(3),m):
                ys = [Q(x,p**2)+Q(11,p) for x in xs]
                assert prime_decode(means(ys,p-1),p)==(m==p and xs[0]!=xs[-1])
                tests+=1
        print('prime decoder bounded shifted rational checks',p,tests)


if __name__=='__main__':
    original()
    triangular()

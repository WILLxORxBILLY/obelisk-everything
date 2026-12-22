"""Verify the all-wire resolution construction, using exact integers and fractions."""
from fractions import Fraction as F
from math import lcm
from itertools import combinations

if not __debug__:
    raise RuntimeError("Assertions required")


def read(y, q):
    return tuple(int(q*(z % 1)) for z in (y,y+F(1,2),-y,F(1,2)-y))


def test_grid(q):
    P = lcm(q, 2)
    interior = [read(F(2*i+1,2*P),q) for i in range(P)]
    boundary = [read(F(i,P),q) for i in range(P)]
    assert len(set(interior+boundary)) == 2*P
    for j, sig in enumerate(interior+boundary):
        test = any((sig[k]+sig[k+2])%q == 0 for k in (0,1))
        assert test == (j>=P)
    for i in range(P):
        for a in (1, 2, 3):
            assert read(F(4*i+a,4*P),q)==interior[i]
        assert read(-3*F(i,P),q)==boundary[-3*i % P]
    return P


def test_family(q,h):
    P = lcm(q,2)
    N = min(2*((h+1)//2), 2*P)
    m = 2
    while 3**m <= 4*P:
        m += 2
    base = 3**m
    tags = 1
    while 3**tags < N:
        tags += 1
    nums = []
    for i in range(N):
        a = 3
        for j in range(h):
            center = j if j < N-1 else 0
            b = 0 if i == N-1 else min((i-center)%(N-1),(center-i)%(N-1))
            c = ((2*b+1)*base)//(2*P)
            assert 4*P*c > (4*b+1)*base and 4*P*(c+1)<(4*b+3)*base
            a = base*a+c
        a = 3**tags*a+i
        a = 3*a + a%2
        nums.append(a)
    den = 3**(2+m*h+tags+1)-1
    assert len(set(nums))==N and all(0<a<den and a%2==0 for a in nums)
    times = [2+m*j for j in range(h)]
    edges=set()
    for n in times:
        bins={}
        exact=set()
        for i,a in enumerate(nums):
            z=((-3)**n*a)%den
            exact.add(z)
            wires = [(2*z)% (2*den),(2*z+den)%(2*den),(-2*z)%(2*den),(-2*z+den)%(2*den)]
            sig=tuple(x*q//(2*den) for x in wires)
            for x in wires:
                v=x*q%(2*den)
                assert min(v,2*den-v)*4*P>2*den*q
            bins.setdefault(sig,[]).append(i)
        assert len(exact)==N and all(len(b)==2 for b in bins.values())
        edges.update(tuple(b) for b in bins.values())
    assert edges==set(combinations(range(N),2))
    return N, m, h*N*4


if __name__=='__main__':
    print("The Resolution Ceiling Theorem")
    for q in range(2,65):
        test_grid(q)
    print('All boundary and interior signatures tested at Q=2..64.')
    total=0
    for q in (2,3,4,5,6,7,8,9,10,11,12,18,27):
        P=lcm(q,2)
        for h in sorted({1,2,3,7,8,2*P-2,2*P-1,2*P,2*P+1,35}):
            N,m,c=test_family(q,h)
            total+=c
            if q in (9,10) and h==35:
                print('Q',q,'h',h,'even block length',m,'labels',N,'bits',(N-1).bit_length())
    print(total,'wire readings including strict margins verified. All target graphs complete.')
    print("The Split Bin Theorem")
    expected={9:((0,4,8,4),(0,5,8,3)),10:((0,5,9,4),(0,5,9,4)),18:((0,9,17,8),(1,10,16,7))}
    for q in expected:
        observed=tuple(read(9*x,q) for x in (F(1,180),F(1,150)))
        assert observed==expected[q]
        print('Q',q,observed,'bits',int(observed[0]==observed[1]))
    print('Finite examples only. The all-horizon bound and realization are written proofs.')

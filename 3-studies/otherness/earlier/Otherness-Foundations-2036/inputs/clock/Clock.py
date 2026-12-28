"""Finite certificates for Clock.md. Standard Python, no external package."""
from fractions import Fraction as F
from math import comb
from itertools import product

if not __debug__:
    raise RuntimeError("Use ordinary Python with assertions enabled.")


def jury(R, bias):
    """Enclose success and predecessor via the central-tie recurrence."""
    assert R % 2 == 1 and R >= 3
    p = (1+bias)/2
    scale = 10**36
    mul = p*(1-p)
    lo = hi = total_lo = total_hi = scale
    for i in range(1, (R+1)//2):
        a, b = (4*i-2)*mul.numerator, i*mul.denominator
        last = total_hi
        lo = (lo*a)//b
        hi = (hi*a+b-1)//b
        total_lo += lo
        total_hi += hi
    return (1+bias*last/scale)/2, (1+bias*total_lo/scale)/2


def outward(r, upward=False):
    x = r*10**14
    a = -((-x)//1) if upward else (x//1)
    return f"{a//10**14}.{a%10**14:014d}"


def count_widths(k, unit):
    N = 4**k - 1
    feasible = [(a,b) for a in range(1,2*k+2) for b in range(1,2*k+2)
                if (2**(unit*a)-1)*(2**(unit*b)-1) >= N]
    common = min(max(a,b) for a,b in feasible)
    total = min(a+b for a,b in feasible)
    assert common == k//unit + 1
    assert total == 2*k//unit + 1
    if total >= 4:
        assert (total//2, total-total//2) in feasible
    return common, total


def sign(x,i):
    return 1-2*(bin(x&i).count("1") % 2)


def pad_test():
    # Walsh character labels 1 and 2 name the two stored coordinates.
    # Off-diagonal Pauli matrices have zero mean on these diagonal states.
    # Labels with additional Z factors vanish by the maximally mixed spare.
    for x,y,i,j in product(range(4),range(4),range(1,4),range(1,4)):
        avg = sum(sign(x^z,i)*sign(y^z,j) for z in range(4))
        assert avg == (4*sign(x^y,i) if i == j else 0)


def menus(n,R):
    k = n//2
    N = 2**n-1
    epsilon = F(1,10**7)
    previous, clean = jury(R,F(1,N))
    _, actual = jury(R,(1-epsilon)/N)
    assert previous < F(19,20) < actual <= clean
    assert R*(1-epsilon)>N
    a = F(R,N)
    freq = [F(0)]*N
    probs = []
    widths = [count_widths(k,u) for u in (1,2)]
    menu_counts = []
    for i in range(N):
        m = ((i+1)*R)//N - (i*R)//N
        f = a/2-((i+1)*a % 1)
        assert 0 < f < m
        probs += [f/m,1-f/m]
        menu_counts.append(m)
        freq[i] += m-f
        freq[(i+1)%N] += f
        left, right = i+1, (i+1)%N+1
        reserve = [left,right,left^right]
        assert len(set(reserve)) == 3 and min(reserve)>0
        for unit,(common,total) in zip((1,2),widths):
            if common<2:
                continue
            A,B = (total//2,total-total//2) if total>=4 else (common,common)
            pairs = [(j,j) for j in range(1,4)]
            for t in product(range(1,2**(unit*A)),range(1,2**(unit*B))):
                if len(pairs)==N:
                    break
                if t not in pairs[:3]:
                    pairs.append(t)
            rest = [t for t in range(1,N+1) if t not in reserve]
            assignment = dict(zip(reserve+rest,pairs))
            assert len(assignment)==N and len(set(assignment.values()))==N
            assert [assignment[t] for t in reserve]==[(1,1),(2,2),(3,3)]
    assert sum(menu_counts)==R and set(freq)=={a}
    print(f"n={n} R={R} predecessor upper {outward(previous,True)}"
          f" clean lower {outward(clean)} perturbed lower {outward(actual)}")
    print("  menu repetitions",sorted(set(menu_counts)),"late probability range",
          outward(min(probs)),outward(max(probs),True))
    print("  rank bounds (common cap,total) classical,quantum",widths)
    if n==8:
        assert actual > F(95000041198,10**11)
        print("  optimal classical and separable-qubit total uses",R*9,R*5)
        assert R*9==1583343 and R*5==879635


def masses(n,bias):
    p = (1+bias)/2
    a,b = p.numerator,p.denominator
    seq = [comb(n,i)*a**i*(b-a)**(n-i) for i in range(n+1)]
    assert sum(seq)==b**n
    return seq,b**n


def obstruction():
    v,u=F(1,15)+F(1,1000),F(1,15)-F(8,7000)
    assert 8*v+7*u==1 and v*v<2*u*u
    A,aa=masses(320,v)
    B,bb=masses(287,u)
    score=sum(max(a*b,c*d) for a,c in zip(A,reversed(A))
              for b,d in zip(B,reversed(B)))
    value=F(score,2*aa*bb)
    assert value < F(949983,10**6)
    print("n=4 one-qubit arm obstruction. Equal prior success upper",outward(value,True))


if __name__ == '__main__':
    for k in range(1,17):
        for unit in [1,2]:
            count_widths(k,unit)
    pad_test()
    for n,R in [(4,607),(6,10737),(8,175927)]:
        menus(n,R)
    obstruction()
    print("All finite clock checks passed.")


"""Run-length and conditional projection checks, with integer path counts.
No supplied law from hidden-return. All populations here are explicit tests.
Run from this directory with python3 -I runs.py.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import comb

if not __debug__:
    raise RuntimeError("Assertions must be enabled")


def signbit(w):
    return w.bit_count() % 2


def record(w):
    # z0,...,z8,c0,c1,c2 in low-to-high bit order
    return (w ^ (w >> 3) ^ (w >> 6)) & 7


def cycle(k):
    # Euler tour of overlapping (k-1)-bit words
    mask = (1 << (k-1)) - 1
    # For k=9 this preference makes the integrated sign balanced,
    # allowing one cycle to fit an entire active bank.
    outgoing = [[1, 0] if k==9 and not (j & 4) else [0, 1]
                for j in range(mask + 1)]
    stack, tour = [0], []
    while stack:
        j = stack[-1]
        if outgoing[j]:
            stack.append(((j << 1) | outgoing[j].pop()) & mask)
        else:
            tour.append(stack.pop())
    assert tour[0] == tour[-1]
    c = [u & 1 for u in tour[:0:-1]]
    assert len(c) == (1 << k)
    doubled = c+c
    assert {tuple(doubled[j:j+k]) for j in range(len(c))} == set(product((0, 1), repeat=k))
    return c


def realize(c):
    # Put cycles on all 8 actual 512-word banks.
    successor, phase = {}, {}
    for v in range(8):
        pools = [[x for x in range(4096) if record(x)==v and signbit(x)==s]
                 for s in (0, 1)]
        assert [len(p) for p in pools] == [256, 256]
        starts = [0] if len(c)==512 else [0, 1]*(256//len(c))
        for start in starts:
            s, ring = start, []
            for step in c:
                ring.append(pools[s].pop())
                s ^= step
            assert s == start
            for j, x in enumerate(ring):
                successor[x], phase[x] = ring[(j+1) % len(c)], j
        assert not any(pools)
    assert set(successor) == set(successor.values()) == set(range(4096))
    for x, y in successor.items():
        assert record(x) == record(y)
        assert signbit(x) ^ signbit(y) == c[phase[x]]
        assert phase[y] == (phase[x]+1) % len(c)
    assert Counter(phase.values()) == {j:4096//len(c) for j in range(len(c))}


def flags(c, k):
    # Active name mass 4/890. Each integer entry counts dispatch histories
    # ending in a particular phase with the specified success/failure prefix.
    D, b = 890, 4
    histories = {0:[1]*len(c)}
    for n in range(1, k+2):
        nxt = {}
        for prefix, law in histories.items():
            zero, one = [0]*len(c), [0]*len(c)
            for j, weight in enumerate(law):
                zero[j] += (D-b)*weight
                one[j] += 2*weight
                (one if c[j] else zero)[(j+1) % len(c)] += 2*weight
            nxt[2*prefix] = zero
            nxt[2*prefix+1] = one
        histories = nxt
        assert sum(sum(t) for t in histories.values()) == len(c)*D**n
        if n <= k:
            for word, law in histories.items():
                s = word.bit_count()
                assert sum(law) == len(c)*3**s*(D-3)**(n-s)
        else:
            deficit = 3**n - Q(sum(histories[2**n-1]),len(c))
            assert deficit == 1
            # Initial held name follows the sender's law.
            return Q(8*b, D)*deficit/D**n


def run_moments(c, L, a, b):
    # Independent recursion using C applied to the constant 1.
    D = 286*a+8*b
    assert b % 2 == 0
    q = b//2
    t = [1]*len(c)
    F = []
    for n in range(2*L+1):
        F.append(Q(286*a*a**n+8*b*Q(sum(t),len(c)), D**(n+1)))
        t = [q*(x+c[j]*t[(j+1) % len(c)]) for j,x in enumerate(t)]

    def B(n):
        return sum(comb(n,j)*(-Q(q,D))**(n-j)*F[j] for j in range(n+1))

    assert F[0] == 1
    return F, B(L), B(2*L)


def run_checks():
    print('k   period   first different all-success length   exact deficit')
    for k in range(2, 10):
        c = cycle(k)
        realize(c)
        loss = flags(c,k)
        L = k+1
        assert loss == Q(32,890**(L+1))
        F, u, v = run_moments(c,L,3,4)
        assert all(F[n] == Q(3,890)**n for n in range(L))
        assert Q(3,890)**L - F[L] == loss
        assert u == Q(858,890)*Q(1,890)**L
        assert v-u*u == Q(858*32,890**(2*L+2))
        # Nontrivial visible corrections yet the zero factorization passes.
        F, u, v = run_moments(c,L,1,2)
        assert u == v == 0 and F[1] > Q(1,302)
        print(k, len(c), L, loss)
    for c,a,b in (([0],1,2), ([1],1,1), ([1],3,4), ([0],1,1)):
        F, u, v = run_moments(c,1,2*a,2*b)
        assert v-u*u == F[2]-F[1]**2
        assert (v==u*u>0) == (c==[1] and a==b)
        print('one-step',c[0],'flat:active',a,b,'B1',u,'B2-B1^2',v-u*u)


def projection(weights):
    # Each entry is (number of records, signed bias, weight per name).
    total = sum(n*w for n,m,w in weights)
    mass = [Q(n*w,total) for n,m,w in weights]
    m = [s for n,s,w in weights]
    names = range(len(m))
    assert sum(n for n,s,w in weights)==294
    assert sum(n for n,s,w in weights if s==0)==8
    mu = sum(p*s for p,s in zip(mass,m))
    U = sum(p*(1-s*s) for p,s in zip(mass,m))
    V = 1-mu*mu-U
    lam = V/(1-mu*mu)
    ps = {x:(1+x*mu)/2 for x in (-1,1)}
    joint = {(i,x):mass[i]*(1+x*m[i])/2 for i in names for x in ps}
    K = [[sum(joint[i,x]*joint[j,x]/(mass[i]*ps[x]) for x in ps)
          for j in names] for i in names]
    assert all(sum(row)==1 for row in K)
    assert all(sum(mass[i]*K[i][j] for i in names)==mass[j] for j in names)
    fold = K
    for n in range(1, 10):
        assert all(fold[i][j]==mass[j]*(1+lam**(n-1)*(m[i]-mu)*(m[j]-mu)/(1-mu**2))
                   for i in names for j in names)
        fold = [[sum(fold[i][k]*K[k][j] for k in names) for j in names] for i in names]
    back = {(x,y):sum(joint[i,x]*joint[i,y]/(mass[i]*ps[x]) for i in names)
            for x in ps for y in ps}
    assert all(back[x,y]==lam*(x==y)+(1-lam)*ps[y] for x in ps for y in ps)
    assert sum(ps[x]*back[x,-x] for x in ps)==U/2
    M, Z = (1-V)/2, U**2/4
    assert V == 1-2*M and U**2 == 4*Z
    print('project', 'floor',min(Q(w,total) for n,s,w in weights),
          'mu',mu,'U',U,'M',M,'Z',Z,'lambda',lam,'redraw flip',U/2)
    return mu, U, M, Z, lam, back


if __name__ == '__main__':
    run_checks()
    ref = projection([(269,1,2),(17,-1,2),(8,0,2)])
    assert ref[:5] == (Q(6,7), Q(4,147), Q(8,21), Q(4,21609), Q(35,39))
    assert projection([(267,1,2),(1,1,1),(1,1,3),(17,-1,2),(8,0,2)])==ref
    assert projection([(269,1,3),(17,-1,3),(8,0,4)])!=ref
    print('PASS')

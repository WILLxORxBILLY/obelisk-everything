"""Independent finite checks for the hyperbolic-quadric supersaturation manuscript.
Standard model: V = F_2^m x F_2^m, x = u + q*v (u, v in [0, q)), B(x,y) = u.v' + u'.v,
Q0(x) = u.v.  Run: python3 -B checks.py   (single-threaded, seconds)."""
import itertools, random
from math import comb

def model(m):
    q = 1 << m; N = q*q
    pc = lambda t: bin(t).count('1') & 1
    U = lambda x: x % q; W = lambda x: x // q
    B = [[pc(U(x) & W(y)) ^ pc(U(y) & W(x)) for y in range(N)] for x in range(N)]
    Q0 = [pc(U(x) & W(x)) for x in range(N)]
    lines = sorted({frozenset((x, y, x ^ y)) for x in range(1, N) for y in range(1, N) if B[x][y]})
    # all quadratic forms with polar B: Q0 + linear functional <c,.> via B(c,.)
    quads = []
    for c in range(N):
        Q = [Q0[x] ^ B[c][x] for x in range(N)]
        if sum(1 - 2*t for t in Q) == q:      # Arf 0 (hyperbolic)
            quads.append(frozenset(x for x in range(1, N) if Q[x] == 0))
    return q, N, B, Q0, lines, quads

def T(S, lines):  return sum(1 for L in lines if L <= S)
def Dodd(S, lines): return sum(1 for L in lines if len(L & S) % 2 == 1)

def check_counts(m):
    q, N, B, Q0, lines, quads = model(m)
    M = (q + 2)*(q - 1)//2
    assert len(lines) == N*(N - 1)//12
    assert len(quads) == (N + q)//2 and all(len(Z) == M for Z in quads)
    assert all(T(Z, lines) == 0 for Z in quads)
    T1 = q*(q + 2)//8
    Z = quads[0]; nons = [x for x in range(1, N) if x not in Z]
    assert all(T(Z | {p}, lines) == T1 for p in nons)
    # distinct bases differ in exactly N/2 nonzero points? (symmetric difference of zero sets)
    assert all(len(Z ^ Z2) == N//2 for Z2 in quads if Z2 != Z)
    return q, N, M, T1

def lemma_tests(m, trials):
    q, N, B, Q0, lines, quads = model(m)
    rng = random.Random(1)
    through = {x: [L for L in lines if x in L] for x in range(1, N)}
    for _ in range(trials):
        S = frozenset(x for x in range(1, N) if rng.random() < rng.choice([0.3, 0.5, 0.6]))
        h = [1] + [1 if x in S else -1 for x in range(1, N)]
        D = Dodd(S, lines); t = T(S, lines); H = sum(h)
        d = {x: sum(1 for L in through[x] if len(L & S) % 2) for x in range(1, N)}
        if D:
            assert 4*D >= N                                         # sparsity
            for L in lines:
                if len(L & S) % 2:
                    assert 4*sum(d[x] for x in L) >= N + 8          # three-point degree bound
        for p in range(1, N):
            assert d[p]*(N + 4 - 4*d[p]) <= 4*D                     # cut bound (unordered degree)
        Wt = [sum(h[y]*(-1)**B[x][y] for y in range(N)) for x in range(N)]
        S1 = sum((Wt[x] - q*h[x])**2 for x in range(N))
        assert S1 + 16*q*(D - 4*t) == 2*q*(q - H)*(q + H + q*q)     # square identity, any H
    return True

def edits_example():
    m = 4; q, N, B, Q0, lines, quads = model(m)
    Z = frozenset(x for x in range(1, N) if Q0[x] == 0)
    P = {17, 19, 21, 23}; T1 = q*(q + 2)//8
    out = []
    for R in ({1, 3, 5}, {1, 9, 129}, {1, 9, 16}, {1, 16, 18}):
        assert all(Q0[p] == 1 for p in P) and all(r in Z for r in R)
        S = (Z - R) | P
        e = sum(B[p][r] for p in P for r in R)
        c = sum(1 for p in P for r, s in itertools.combinations(sorted(R), 2) if B[r][s] and r ^ s == p)
        tP = sum(1 for L in lines if L <= P)
        dists = sorted(len(S ^ Zq) for Zq in quads)
        t = T(S, lines)
        assert t == 4*T1 - e + c + tP
        out.append((sorted(R), t, e, c, tP, dists[0], dists[1]))
    return out

def exhaust_q4():
    q, N, B, Q0, lines, quads = model(2)
    T1 = 3; res = {}
    for C in itertools.combinations(range(1, N), 5):
        S = frozenset(range(1, N)) - frozenset(C)
        d = min(len(S ^ Z) for Z in quads); t = T(S, lines)
        res.setdefault(d, []).append(t)
    return {d: (len(v), min(v), sum(1 for t in v if t == min(v))) for d, v in sorted(res.items())}

def poly_q8():
    # integer implications used in the m = 3, k = 3 argument
    for w in range(-26, 200):
        if w % 4 != 2: continue
        for t in (1, -1):
            assert 4520 - 1664*t + 868*w - 158*w*w <= 9*(w**3 + 12*(w - 8*t)**2)
    LHS = 4520*64 - 1664*10 + 868*64 - 158*4096
    for D in range(0, 400):
        rhs = 9*(26*4096 - 64*(4032 - 24*D)) + 108*(128*(4*24 - D) - 2624)
        assert rhs < LHS, (D, rhs, LHS)
    for b in range(0, 7):     # linear sign, k = 7
        a = b + 4
        assert 7*32*((32 - 2*b)*32*a - 4*32*24) > 64*32*b*(32 - b) + 49*32*a*(32 - a)
    for b in range(5, 9):     # hyperbolic twist, k = 10
        a = b + 1; c, j, d = 36, 28, 4
        assert 10*j*((c - 2*b)*(c + d)*a - 4*c*24) > 64*c*b*(c - b) + 100*j*a*(j - a) - 2*10*a*(-32*b)
    for b in (3, 4): assert (b + 1)*(64 + 16 - 8*b) > 8*24
    for b in range(0, 5): assert (b + 9)*(64 - 16 - 8*b) > 8*24
    return True

if __name__ == '__main__':
    for m in (1, 2, 3, 4):
        print('m=%d  q,N,M,T1 =' % m, check_counts(m))
    print('lemma tests q=4:', lemma_tests(2, 300), ' q=8:', lemma_tests(3, 40))
    print('m=4 worked example (R, T, cross contacts, double hits, lines in P, nearest, second):')
    for row in edits_example(): print('  ', row)
    print('q=4 exhaustive, nearest distance -> (sets, min T, minimizers):', exhaust_q4())
    print('m=3, k=3 integer inequalities:', poly_q8())

def pool_count(m, k):
    """Number of equality configurations (k additions, k-1 deletions) around one fixed base."""
    from itertools import combinations
    q, N, B, Q0, lines, quads = model(m)
    Z = [x for x in range(1, N) if Q0[x] == 0]; nons = [x for x in range(1, N) if Q0[x] == 1]
    total = 0
    for R in combinations(Z, k - 1):
        bad = {r ^ s for r, s in combinations(R, 2) if B[r][s]}
        pool = [x for x in nons if all(B[x][r] for r in R) and x not in bad]
        total += comb(len(pool), k)
    return total

if __name__ == '__main__':
    q = 8; N = 64; M = 35; C1 = M*N//8; C0 = comb(M, 2) - C1
    formula = C0*comb(N//8, 3) + C1*comb(N//8 + q//4 - 1, 3)
    print('m=3, k=3 equality configurations per base: enumerated', pool_count(3, 3), ' formula', formula, ' total over', M + 1, 'bases', (M + 1)*formula)

def small_extras():
    import itertools
    q, N, B, Q0, lines, quads = model(2)
    ell = []
    for c in range(N):
        Q = [Q0[x] ^ B[c][x] for x in range(N)]
        if sum(1 - 2*t for t in Q) == -q:
            ell.append(frozenset(x for x in range(1, N) if Q[x] == 1))
    far = [S for S in (frozenset(range(1, N)) - frozenset(C) for C in itertools.combinations(range(1, N), 5))
           if min(len(S ^ Z) for Z in quads) == 7]
    k2 = pool_count(3, 2)
    return sorted(map(sorted, far)) == sorted(map(sorted, ell)), [T(S, lines) for S in ell], k2

if __name__ == '__main__':
    print('m=2: distance-7 sets = nonsingular sets of the 6 elliptic forms; their T; m=3,k=2 configs per base:', small_extras())

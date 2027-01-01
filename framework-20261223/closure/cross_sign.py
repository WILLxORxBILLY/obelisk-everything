#!/usr/bin/env python3
"""Exact checks for PRIMITIVE-CLOSURE-AUDIT.md (framework session, Jan 1, 2027).
No floating point. No randomness. Standard library only.
Algebra: n generators g_i with g_i^2 = 1 and g_i g_j = (-1)^C[i][j] g_j g_i (i != j).
Basis: ordered monomials (bit masks). Coefficients: integers (the 1/sqrt(2) of a
normalized lift is left out; it does not change any equation of the form P = s Q)."""
import itertools

def mono(a, b, C, n):
    """g_a g_b = sign * g_(a xor b), for ordered monomials a, b."""
    s = 0
    for j in range(n):
        if b >> j & 1:
            for i in range(j + 1, n):
                if a >> i & 1:
                    s ^= C[i][j]
    return (-1) ** s, a ^ b

def mul(P, Q, C, n):
    R = {}
    for a, p in P.items():
        for b, q in Q.items():
            s, m = mono(a, b, C, n)
            R[m] = R.get(m, 0) + s * p * q
    return {m: v for m, v in R.items() if v}

def scale(P, s): return {m: s * v for m, v in P.items()}
def gen(i, c=1): return {1 << i: c}
def add(*Ps):
    R = {}
    for P in Ps:
        for m, v in P.items(): R[m] = R.get(m, 0) + v
    return {m: v for m, v in R.items() if v}

out = []
def say(*a): out.append(' '.join(str(x) for x in a))

# ---------------------------------------------------------------- 1. the discriminator
# x, y, z, w = g0..g3. Within a pair: anticommute. Cross matrix M[i][j] for (x,y) x (z,w).
say('1. Two contacts U = a x + b y, V = c z + d w; all 16 cross matrices M, all 16 sign choices.')
classes = {}
for Mbits in range(16):
    M = [[Mbits >> 0 & 1, Mbits >> 1 & 1], [Mbits >> 2 & 1, Mbits >> 3 & 1]]
    C = [[0] * 4 for _ in range(4)]
    C[0][1] = C[1][0] = C[2][3] = C[3][2] = 1
    for i in range(2):
        for j in range(2):
            C[i][2 + j] = C[2 + j][i] = M[i][j]
    res = set()
    for a, b, c, d in itertools.product((1, -1), repeat=4):
        U = add(gen(0, a), gen(1, b)); V = add(gen(2, c), gen(3, d))
        UV = mul(U, V, C, 4); VU = mul(V, U, C, 4)
        lam = [s for s in (1, -1) if UV == scale(VU, s)]
        res.add(lam[0] if lam else 0)
    assert len(res) == 1, (M, res)
    lam = res.pop()
    const = M[0][0] == M[0][1] == M[1][0] == M[1][1]
    assert (lam != 0) == const
    if const: assert lam == (-1) ** M[0][0]
    classes.setdefault(lam, []).append(Mbits)
say('   UV = +VU (commute): M =', classes[1], '(all zero: silent sides)')
say('   UV = -VU (anticommute): M =', classes[-1], '(all one: common chart)')
say('   no scalar relation:', len(classes[0]), 'mixed matrices')

say('1b. The same 16 matrices inside the algebra of the four parents alone (no other generators).')
own_comm = []
for Mbits in range(16):
    M = [[Mbits >> 0 & 1, Mbits >> 1 & 1], [Mbits >> 2 & 1, Mbits >> 3 & 1]]
    C = [[0] * 4 for _ in range(4)]
    C[0][1] = C[1][0] = C[2][3] = C[3][2] = 1
    for i in range(2):
        for j in range(2):
            C[i][2 + j] = C[2 + j][i] = M[i][j]
    U = add(gen(0), gen(1)); V = add(gen(2), gen(3))
    K = mul(mul(mul(U, V, C, 4), U, C, 4), V, C, 4)          # 4 x (U V U^-1 V^-1)
    central = all(mul(K, gen(i), C, 4) == mul(gen(i), K, C, 4) for i in range(4))
    if central: own_comm.append((Mbits, K))
say('   the commutator U V U^-1 V^-1 commutes with all four parents for M =', [m for m, _ in own_comm])
say('   for M = 6 and 9 it is +-(x y z w), not a scalar: the pair algebra has a center beyond the scalars there.')
say('   In any ambient whose comparison form is nondegenerate and holds x, y, z, w independent, x y z w is not central,')
say('   so there the conjugations do not commute for all 14 mixed M, as the handoff says (its premise "nondegenerate ambient").')

# ---------------------------------------------------------------- 2. the two claims of the cover, audited
say('2. Coherent-contact cover, two claims, all-anticommuting chart on 4 marks (unnormalized, so 1 -> 2, -1 -> -8).')
C = [[0 if i == j else 1 for j in range(4)] for i in range(4)]
ue = add(gen(0), gen(1)); uf = add(gen(2), gen(3)); ug = add(gen(1), gen(2))
one = {0: 1}
comm = mul(mul(ue, uf, C, 4), mul(ue, uf, C, 4), C, 4)
assert comm == scale(one, -4)       # (ue uf)^2 = -1 after normalization (factor 2*2)
anti = add(mul(ue, ug, C, 4), mul(ug, ue, C, 4))
assert anti == scale(one, 2)        # ue ug + ug ue = 1 after normalization (factor 2)
p = mul(ue, ug, C, 4); cube = mul(mul(p, p, C, 4), p, C, 4)
assert cube == scale(one, -8)       # (ue ug)^3 = -1 after normalization (factor 8)
say('   disjoint: (u_e u_f)^2 = -1; adjacent: u_e u_g + u_g u_e = 1 and (u_e u_g)^3 = -1. All hold.')

# ---------------------------------------------------------------- 3. the order-record law
def chart(k, c):
    """k contacts on 2k generators; inside a contact anticommute; contacts a<b: constant c[(a,b)]."""
    n = 2 * k; C = [[0] * n for _ in range(n)]
    for a in range(k):
        C[2*a][2*a+1] = C[2*a+1][2*a] = 1
    for (a, b), v in c.items():
        for i in (2*a, 2*a+1):
            for j in (2*b, 2*b+1):
                C[i][j] = C[j][i] = v
    return C, n

def predicted(W1, W2, c):
    """Sign from the order record alone: match the r-th call of contact a in W1 with the r-th in W2;
    each pair of calls of different contacts whose order differs gives (-1)^c(a,b)."""
    pos = []
    cnt = {}
    for t in W1:
        r = cnt.get(t, 0); cnt[t] = r + 1; pos.append((t, r))
    where = {}
    cnt = {}
    for i, t in enumerate(W2):
        r = cnt.get(t, 0); cnt[t] = r + 1; where[(t, r)] = i
    s = 0
    for i in range(len(pos)):
        for j in range(i + 1, len(pos)):
            a, b = pos[i][0], pos[j][0]
            if a != b and where[pos[i]] > where[pos[j]]:
                s ^= c[(min(a, b), max(a, b))]
    return (-1) ** s

say('3. Order-record law: words over k pairwise disjoint contacts with constant cross blocks.')
checked = 0
for k, L in ((2, 6), (3, 5), (4, 4)):
    pairs = [(a, b) for a in range(k) for b in range(a + 1, k)]
    for bits in range(2 ** len(pairs)):
        c = {p: bits >> i & 1 for i, p in enumerate(pairs)}
        C, n = chart(k, c)
        for signs in ((1, 1),) * 1:
            u = [add(gen(2*a, 1), gen(2*a+1, (-1) ** a)) for a in range(k)]   # mixed local signs on purpose
            prod = {}
            for length in range(2, L + 1):
                for W in itertools.product(range(k), repeat=length):
                    P = one
                    for t in W: P = mul(P, u[t], C, n)
                    key = tuple(sorted(W))
                    prod.setdefault(key, []).append((W, P))
            for key, lst in prod.items():
                W0, P0 = lst[0]
                for W, P in lst[1:]:
                    s = predicted(W0, W, c)
                    assert P == scale(P0, s), (k, c, W0, W)
                    checked += 1
say('   k = 2 (words to length 6), 3 (to 5), 4 (to 4); every constant pattern; every pair of words with one multiset:')
say('   literal product of the second = (order-record sign) x literal product of the first, in', checked, 'comparisons, no failure.')

# ---------------------------------------------------------------- 4. the register side (F18 turns over F2)
say('4. Register side: parents as profiles over F2 with the standard alternating form on 4 pairs.')
N = 8
def B(p, q):
    return sum(((p >> (2*i)) & 1) * ((q >> (2*i+1)) & 1) + ((p >> (2*i+1)) & 1) * ((q >> (2*i)) & 1) for i in range(N // 2)) % 2
def turn(p, x): return x ^ p if B(p, x) else x
def rank(vs):
    basis = []
    for v in vs:
        for b in basis:
            if v ^ b < v: v ^= b
        if v:
            basis.append(v); basis.sort(reverse=True)
    return len(basis)
found = {}
for x, y, z, w in itertools.product(range(1, 2 ** 6), repeat=4):   # search in the first three pairs
    if B(x, y) != 1 or B(z, w) != 1: continue
    Mb = B(x, z) | B(x, w) << 1 | B(y, z) << 2 | B(y, w) << 3
    if Mb in found or rank([x, y, z, w]) < 4: continue
    found[Mb] = (x, y, z, w)
    if len(found) == 16: break
assert len(found) == 16
say('   all 16 cross matrices are realized by four independent profiles.')
acts = {}
for Mb, (x, y, z, w) in sorted(found.items()):
    e, f = x ^ y, z ^ w
    par = (x, y, z, w)
    te = tuple(par.index(turn(e, q)) if turn(e, q) in par else -1 for q in par)
    tf = tuple(par.index(turn(f, q)) if turn(f, q) in par else -1 for q in par)
    ef = tuple(turn(e, turn(f, q)) for q in par); fe = tuple(turn(f, turn(e, q)) for q in par)
    acts[Mb] = (te, tf, ef == fe)
for Mb in (0, 15):
    te, tf, c = acts[Mb]
    assert te == (1, 0, 2, 3) and tf == (0, 1, 3, 2) and c
mixed_noncomm = [Mb for Mb in range(1, 15) if not acts[Mb][2]]
say('   M all zero and M all one: turn by x+y swaps x, y and fixes z, w; turn by z+w swaps z, w and fixes x, y; the two turns commute.')
say('   So the register turns act alike in both, and the literal commutator sign is +1 in one and -1 in the other (part 1).')
say('   The one comparison B(x, z) tells them apart: 0 against 1.')
say('   mixed matrices where the two turns do not commute on the parents:', len(mixed_noncomm), 'of 14')
say('   the signless register turns commute for M =', [Mb for Mb in range(16) if acts[Mb][2]], '(8 of the 14 mixed do not):')
say('   the register, which has no signs, sees the rows-or-columns-constant and diagonal patterns as commuting.')
print('\n'.join(out))

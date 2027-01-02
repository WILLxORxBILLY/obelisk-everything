# x used once on each side: B(P(x), Q(x)), P and Q walks. Build the circuit as planned and check it.
import random, sys
from circ import Reg, world
m = int(sys.argv[1]) if len(sys.argv) > 1 else 4
D, N, B, turn, tt, inputs = world(m)
rng = random.Random(7)
def walk_value(steps, x):
    u = x
    for k, s in steps: u = turn(s, u) if k == "by" else turn(u, s)
    return u
def analyse(steps):
    """first-failure form: conditions b_j (as functions), failure constants c_j, final isometry (as a function x -> A x) and alpha"""
    # carrier is A x + alpha; represent A by its action on basis vectors
    A = [1 << i for i in range(D)]; alpha = 0
    conds, consts, nby = [], [], 0
    def applyA(x):
        r = alpha
        for i in range(D):
            if x >> i & 1: r ^= A[i]
        return r
    for idx, (k, s) in enumerate(steps):
        if k == "by":
            A = [turn(s, a) ^ (0) for a in A]  # T_s is linear: T_s(a) = a + B(s,a) s
            A = [a for a in A]; alpha = turn(s, alpha); nby += 1
        else:
            A0, al0 = list(A), alpha
            cond = (lambda x, A0=A0, al0=al0, s=s: B(sum_vec(A0, x) ^ al0, s))
            # failure: the carrier becomes s, then the rest of the walk acts on a constant
            c = s
            for k2, s2 in steps[idx + 1:]: c = turn(s2, c) if k2 == "by" else turn(c, s2)
            conds.append(cond); consts.append(c); alpha ^= s
    return conds, consts, A, alpha, nby
def sum_vec(A, x):
    r = 0
    for i in range(D):
        if x >> i & 1: r ^= A[i]
    return r
def build(P, Q):
    reg = Reg(N, inputs)
    cP, kP, AP, aP, fP = analyse(P); cQ, kQ, AQ, aQ, fQ = analyse(Q)
    bP = [tt(c) for c in cP]; bQ = [tt(c) for c in cQ]
    # Q's prefix products rho_k
    rho = [reg.full]
    for k, b in enumerate(bQ): rho.append(b if k == 0 else reg.AND(rho[-1], b))
    noneQ = rho[-1]
    failQ = [rho[k] ^ rho[k + 1] for k in range(len(bQ))]
    # [none^Q] times affine forms, shared over their span
    prods = {}
    def noneQ_times(lam):   # lam: truth table of an affine form; returns [none^Q] * lam, reusing the span of products made
        key = lam
        if not bQ: return lam
        # try to express lam as a sum of already multiplied forms (plus a constant)
        basis = list(prods.items())
        # brute small: maintain an echelon over the forms
        r = lam; combo = 0
        for f, pf in sorted(basis, key=lambda t: -t[0].bit_length()):
            pass
        # simple path: if lam or lam^full already done, reuse; else multiply
        if lam in prods: return prods[lam]
        if (lam ^ reg.full) in prods: return prods[lam ^ reg.full] ^ noneQ
        p = reg.AND(noneQ, lam); prods[lam] = p; return p
    QC = lambda x: sum_vec(AQ, x) ^ aQ
    def G_const(c):   # B(c, Q(x)) as a wire: linear in Q's indicators plus [none^Q] * affine
        g = 0
        for k, d in enumerate(kQ):
            if B(c, d): g ^= failQ[k]
        lam = tt(lambda x: B(c, QC(x)))
        return g ^ noneQ_times(lam)
    G = [G_const(c) for c in kP]
    # G_none = B(A x + alpha, Q(x)) = sum_k fail_k * mu_k(x) + [none^Q] * (q(x) + affine)
    PA = lambda x: sum_vec(AP, x) ^ aP
    gn = 0
    for k, d in enumerate(kQ):
        mu = tt(lambda x, d=d: B(PA(x), d))
        if mu == 0: continue
        if mu == reg.full: gn ^= failQ[k]; continue
        gn ^= reg.AND(failQ[k], mu)
    qfull = tt(lambda x: B(PA(x), QC(x)))   # quadratic form plus affine part
    # write qfull as a sum of products of affine forms (Dickson), then times [none^Q]
    qwire = quad(reg, qfull)
    gn ^= (reg.AND(noneQ, qwire) if bQ else qwire)
    # Horner over P
    if not bP: out = gn
    else:
        H = G[-1] ^ gn
        for j in range(len(bP) - 1, 0, -1): H = G[j - 1] ^ G[j] ^ 0 if False else (G[j - 1] ^ G[j]) ^ reg.AND(bP[j], H)
        out = G[0] ^ reg.AND(bP[0], H)
    truth = tt(lambda x: B(walk_value(P, x), walk_value(Q, x)))
    assert reg.inspan(out) and out == truth, "wrong output"
    return reg.ands, len(bP), len(bQ), fP, fQ
def quad(reg, f):
    """a function of degree <= 2 in x's bits, as products of affine forms: returns a wire equal to f"""
    # ANF
    a = [(f >> x) & 1 for x in range(N)]
    for i in range(D):
        for x in range(N):
            if x >> i & 1: a[x] ^= a[x ^ (1 << i)]
    mons = [x for x in range(N) if a[x]]
    assert all(bin(x).count("1") <= 2 for x in mons), "degree above 2"
    Q = {x for x in mons if bin(x).count("1") == 2}; L = [x for x in mons if bin(x).count("1") < 2]
    wire = 0
    for x in L: wire ^= (reg.full if x == 0 else tt(lambda y, x=x: (y & x) != 0))
    Q = set(Q)
    while Q:
        mon = min(Q); i, j = [k for k in range(D) if mon >> k & 1]
        # q = x_i x_j + x_i L_i + x_j L_j + rest: (x_i + L_j)(x_j + L_i) + L_i L_j + rest
        Li = {k for k in range(D) if k not in (i, j) and ((1 << i) | (1 << k)) in Q}
        Lj = {k for k in range(D) if k not in (i, j) and ((1 << j) | (1 << k)) in Q}
        u = tt(lambda y: ((y >> i) & 1) ^ (sum((y >> k) & 1 for k in Lj) & 1))
        v = tt(lambda y: ((y >> j) & 1) ^ (sum((y >> k) & 1 for k in Li) & 1))
        wire ^= reg.AND(u, v)
        for k in Li: Q ^= {(1 << i) | (1 << k)}
        for k in Lj: Q ^= {(1 << j) | (1 << k)}
        Q ^= {mon}
        for k in Li:
            for l in Lj:
                if k != l: Q ^= {(1 << k) | (1 << l)}
                else: wire ^= tt(lambda y, k=k: (y >> k) & 1)
    return wire
if __name__ == "__main__":
    worst = 0; cnt = 0
    for trial in range(int(sys.argv[2]) if len(sys.argv) > 2 else 200):
        P = [(rng.choice(["by", "turns"]), rng.randrange(1, N)) for _ in range(rng.randint(0, 8))]
        Q = [(rng.choice(["by", "turns"]), rng.randrange(1, N)) for _ in range(rng.randint(0, 8))]
        ands, pP, pQ, fP, fQ = build(P, Q)
        turns = len(P) + len(Q)
        worst = max(worst, ands - 2 * turns); cnt += 1
    print("checked", cnt, "pairs of walks; max of (products - 2*turns):", worst)

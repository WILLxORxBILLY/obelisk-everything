# both uses of x in one compared thing: B(tree(x), g), the tree has exactly two x leaves. Build the circuit and check it.
import random, sys
from circ import Reg, world
import twoside as TS
m = TS.m; D, N, B, turn = TS.D, TS.N, TS.B, TS.turn; tt, inputs, sum_vec, analyse, quad = TS.tt, TS.inputs, TS.sum_vec, TS.analyse, TS.quad
rng = random.Random(11)
def ev(tr, x):
    if tr == "x": return x
    if tr[0] == "f": return tr[1]
    return turn(ev(tr[1], x), ev(tr[2], x))
def nx(tr): return 1 if tr == "x" else (0 if tr[0] == "f" else nx(tr[1]) + nx(tr[2]))
def nturns(tr): return 0 if tr == "x" or tr[0] == "f" else nturns(tr[1]) + nturns(tr[2]) + 1
def to_walk(tr):
    if tr == "x": return []
    s, t = tr[1], tr[2]
    if nx(s) == 1: return to_walk(s) + [("turns", ev(t, 0))]
    return to_walk(t) + [("by", ev(s, 0))]
def split(tr):
    """returns (S, T, upper) where the lowest node holding both x is T_S(T) and upper are the steps from it to the root"""
    s, t = tr[1], tr[2]
    if nx(s) == 1 and nx(t) == 1: return s, t, []
    if nx(s) == 2: S, T, up = split(s); return S, T, up + [("turns", ev(t, 0))]
    S, T, up = split(t); return S, T, up + [("by", ev(s, 0))]
def indicators(reg, conds):
    rho = [reg.full]
    for k, b in enumerate(conds): rho.append(b if k == 0 else reg.AND(rho[-1], b))
    return rho[-1], [rho[k] ^ rho[k + 1] for k in range(len(conds))]
def build(tr, g):
    reg = Reg(N, inputs)
    S, T, up = split(tr); Sw, Tw = to_walk(S), to_walk(T)
    cS, kS, AS, aS, fS = analyse(Sw); cT, kT, AT, aT, fT = analyse(Tw)
    bS = [tt(c) for c in cS]; bT = [tt(c) for c in cT]
    noneS, failS = indicators(reg, bS); noneT, failT = indicators(reg, bT)
    SA = lambda x: sum_vec(AS, x) ^ aS; TA = lambda x: sum_vec(AT, x) ^ aT
    memo = {}
    def none_times(none, lam, key, has):
        if not has: return lam
        if (key, lam) in memo: return memo[(key, lam)]
        if (key, lam ^ reg.full) in memo: return memo[(key, lam ^ reg.full)] ^ none
        p = reg.AND(none, lam); memo[(key, lam)] = p; return p
    def readS(h):   # B(S(x), h)
        w = 0
        for k, c in enumerate(kS):
            if B(c, h): w ^= failS[k]
        return w ^ none_times(noneS, tt(lambda x: B(SA(x), h)), "S", bool(bS))
    def readT(h):
        w = 0
        for k, c in enumerate(kT):
            if B(c, h): w ^= failT[k]
        return w ^ none_times(noneT, tt(lambda x: B(TA(x), h)), "T", bool(bT))
    # beta = B(S(x), T(x)): the two-sided construction, with T's indicators shared
    G = []
    for c in kS:   # B(c, T(x))
        G.append(readT(c))
    gn = 0
    for k, d in enumerate(kT):
        mu = tt(lambda x, d=d: B(SA(x), d))
        if mu == 0: continue
        if mu == reg.full: gn ^= failT[k]; continue
        gn ^= reg.AND(failT[k], mu)
    qw = quad(reg, tt(lambda x: B(SA(x), TA(x))))
    gn ^= (reg.AND(noneT, qw) if bT else qw)
    if not bS: beta = gn
    else:
        H = G[-1] ^ gn
        for j in range(len(bS) - 1, 0, -1): H = (G[j - 1] ^ G[j]) ^ reg.AND(bS[j], H)
        beta = G[0] ^ reg.AND(bS[0], H)
    assert beta == tt(lambda x: B(ev(S, x), ev(T, x)))
    def readM(h):   # B(m(x), h) = B(T, h) + beta B(S, h)
        rs = readS(h)
        return readT(h) ^ reg.AND(beta, rs) if rs not in (0, reg.full) else readT(h) ^ (beta if rs else 0)
    # the upper walk, carrier u = F m + alpha
    Fm = lambda h: h    # F^{-1} acts on constants: keep the list of by-steps to invert
    bys = []; alpha = 0; conds = []; consts = []
    def Finv(h):
        for s in reversed(bys): h = turn(s, h)
        return h
    for idx, (k, s) in enumerate(up):
        if k == "by": bys.append(s); alpha = turn(s, alpha)
        else:
            conds.append(readM(Finv(s)) ^ (reg.full if B(alpha, s) else 0))
            c = s
            for k2, s2 in up[idx + 1:]: c = turn(s2, c) if k2 == "by" else turn(c, s2)
            consts.append(c); alpha ^= s
    Knone = readM(Finv(g)) ^ (reg.full if B(alpha, g) else 0)
    K = [reg.full if B(c, g) else 0 for c in consts]
    if not conds: out = Knone
    else:
        H = K[-1] ^ Knone
        for j in range(len(conds) - 1, 0, -1): H = (K[j - 1] ^ K[j]) ^ reg.AND(conds[j], H)
        out = K[0] ^ reg.AND(conds[0], H)
    truth = tt(lambda x: B(ev(tr, x), g))
    assert reg.inspan(out) and out == truth, "wrong output"
    return reg.ands
def rand_tree(k):
    leaves = ["x", "x"] + [("f", rng.randrange(1, N)) for _ in range(k)]
    items = leaves[:]
    while len(items) > 1:
        i, j = rng.sample(range(len(items)), 2); a, b = items[i], items[j]
        items = [it for q, it in enumerate(items) if q not in (i, j)] + [("t", a, b)]
    return items[0]
worst4 = worst2 = -99; cnt = 0
for trial in range(int(sys.argv[3]) if len(sys.argv) > 3 else 200):
    tr = rand_tree(rng.randint(0, int(sys.argv[4]) if len(sys.argv) > 4 else 9)); g = rng.randrange(1, N)
    a = build(tr, g); t = nturns(tr)
    worst4 = max(worst4, a - 4 * t); worst2 = max(worst2, a - 2 * t); cnt += 1
print("checked", cnt, "things with two uses of x; max (products - 4*turns):", worst4, "; max (products - 2*turns):", worst2)

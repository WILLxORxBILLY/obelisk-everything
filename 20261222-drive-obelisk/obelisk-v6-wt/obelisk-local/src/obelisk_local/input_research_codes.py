"""Pure code-boundaries routines from b52ee004. No command, fixture or file I/O."""

import itertools
import math
from collections import defaultdict

import numpy as np

from .input_research_common import require, vector
from .snapshot import schema

R2 = math.sqrt(2)
TOL = 1e-9
CUT = 48


def block_label(n3):
    """Z4 label a of a block with n = 2x in {+-1}^3: a = 1 if prod = +1, a = 3 if prod = -1."""
    return 1 if n3[0] * n3[1] * n3[2] == 1 else 3


def pair_momenta(code, d, j, k, side):
    """Weight-3/2 chiral momenta n in {+-1}^6 on blocks (j, k); side +1 left (a; a), -1 right (a; -a)."""
    out = []
    for n in itertools.product((1, -1), repeat=6):
        a = [0] * d
        a[j], a[k] = block_label(n[:3]), block_label(n[3:])
        if tuple(a + [side * x % 4 for x in a]) in code:
            out.append(n)
    return out


def root_coords(code, d, j, k, side):
    """Pair coordinates i (0..5) with n = +-2e_i present: blocks with the word (2e_b; 2e_b)."""
    out = []
    for slot, b in ((0, j), (1, k)):
        w = [0] * (2 * d)
        w[b] = 2
        w[d + b] = side * 2 % 4
        if tuple(w) in code:
            out += [3 * slot + i for i in range(3)]
    return out


# ---------- cocycle (4.3) and OPE engine ----------


def eps(n, m):
    e = m[5] * sum((n[i] - n[5]) // 2 for i in range(5))
    return -1 if e % 2 else 1


def dot2(n, m):
    """p.q with p = n / sqrt2, q = m / sqrt2 (an integer here)."""
    s = sum(x * y for x, y in zip(n, m))
    assert s % 2 == 0
    return s // 2


def add(st, key, c):
    st[key] += c


def ope(A, B):
    """Singular OPE of A = {n: c}, B = {m: c}. Returns {pole order: state}."""
    poles = {o: defaultdict(float) for o in (1, 2, 3)}
    for n, c in A.items():
        p = [x / R2 for x in n]
        for m, e in B.items():
            h = dot2(n, m)
            if h >= 0:
                continue
            assert h >= -3
            coef = eps(n, m) * c * e
            s = tuple(x + y for x, y in zip(n, m))
            zero = not any(s)
            add(poles[-h], ("1",) if zero else ("V", s), coef)  # (z-w)^h V_s
            if -h - 1 >= 1:  # (z-w)^(h+1) :p.a V_s:
                for i in range(6):
                    if p[i]:
                        add(poles[-h - 1], ("a", i) if zero else ("aV", i, s), coef * p[i])
            if -h - 2 >= 1:  # (z-w)^(h+2) 1/2((p.a)^2 + p.da)
                assert zero
                for i in range(6):
                    for jj in range(i, 6):
                        w = p[i] * p[jj] * (1 if i == jj else 2)
                        if w:
                            add(poles[-h - 2], ("aa", i, jj), coef * w / 2)
                    if p[i]:
                        add(poles[-h - 2], ("da", i), coef * p[i] / 2)
    return {o: {key: v for key, v in st.items() if abs(v) > TOL} for o, st in poles.items()}


def zero_mode(r, B):
    """(J_r)_0 B for J_r = V_r (weight one): the simple pole of V_r(z) B(w)."""
    out = defaultdict(float)
    for m, c in B.items():
        if dot2(r, m) == -1:
            out[tuple(x + y for x, y in zip(r, m))] += eps(r, m) * c
    return {key: v for key, v in out.items() if abs(v) > TOL}


def deriv(state):
    """d/dz of a weight-one state (a_i or V_r)."""
    out = defaultdict(float)
    for key, c in state.items():
        if key[0] == "a":
            out[("da", key[1])] += c
        elif key[0] == "V":
            r = key[1]
            for i in range(6):
                if r[i]:
                    out[("aV", i, r)] += c * r[i] / R2
        else:
            raise ValueError(key)
    return out


def T_state():
    return {("aa", i, i): 0.5 for i in range(6)}


def residual(state, allowed):
    """Least-squares residual of state against span(allowed); returns (residual norm, coefficients)."""
    keys = sorted(set(state) | {k for v in allowed for k in v}, key=str)
    if not allowed:
        return math.sqrt(sum(v * v for v in state.values())), []
    import numpy as np

    M = np.array([[v.get(k, 0.0) for v in allowed] for k in keys])
    y = np.array([state.get(k, 0.0) for k in keys])
    x, *_ = np.linalg.lstsq(M, y, rcond=None)
    return float(np.linalg.norm(M @ x - y)), x


def sub(a, b, s=1.0):
    out = defaultdict(float, a)
    for k, v in b.items():
        out[k] -= s * v
    return {k: v for k, v in out.items() if abs(v) > TOL}


# ---------- supercurrent (4.4) ----------


def Q(x):
    return x[0] * x[1] + x[1] * x[3] + x[3] * x[2] + x[2] * x[4] + x[4] * x[0]


def paper_G(momenta, flip=None):
    G = {}
    for n in momenta:
        if n[0] * n[1] * n[2] * n[3] * n[4] * n[5] != -1:
            continue
        x = [(1 - v) // 2 for v in n]
        G[n] = (-1) ** Q(x) / (2 * R2)
    if flip is not None:
        G[flip] = -G[flip]
    return G


def is_N1(G, c=6.0):
    """G G ~ (2c/3)/(z-w)^3 + 2T/(z-w), nothing else."""
    P = ope(G, G)
    ok = abs(P[3].get(("1",), 0) - 2 * c / 3) < TOL and len(P[3]) == 1
    ok &= not P[2]
    ok &= residual(sub(P[1], T_state(), 2.0), [])[0] < TOL
    return ok


def n4_closure(G, k, tamper=False):
    """Small N=4 (c = 6) closure with R-symmetry su(2)_1 on coordinate k. Returns (ok, detail)."""
    rp = tuple(2 if i == k else 0 for i in range(6))
    rm = tuple(-x for x in rp)
    # J- normalised so that J+ J- ~ 1/(z-w)^2 + 2 J3/(z-w)
    sm = eps(rp, rm)
    Gp = {n: c for n, c in G.items() if n[k] == 1}
    Gm = {n: c for n, c in G.items() if n[k] == -1}
    Ghm = {n: sm * c for n, c in zero_mode(rm, Gp).items()}
    Ghp = zero_mode(rp, Gm)
    if tamper:  # negative control: one wrong sign in G^- hat
        n0 = next(iter(Ghm))
        Ghm[n0] = -Ghm[n0]
    fields = {"G+": Gp, "G-": Gm, "Gh-": Ghm, "Gh+": Ghp}
    # su(2) action closes: J+_0 Gh- = G+, J-_0 Gh+ = G-, J+_0 G+ = 0, J-_0 G- = 0
    chk = [
        residual(sub(zero_mode(rp, Ghm), Gp), [])[0] < TOL,
        residual(sub({n: sm * c for n, c in zero_mode(rm, Ghp).items()}, Gm), [])[0] < TOL,
        not zero_mode(rp, Gp),
        not zero_mode(rm, Gm),
    ]
    J = [{("a", k): 1 / R2}, {("V", rp): 1.0}, {("V", rm): float(sm)}]
    gram, bad = {}, []
    for (na, A), (nb, B) in itertools.product(fields.items(), repeat=2):
        P = ope(A, B)
        p3 = P[3].get(("1",), 0.0)
        gram[na, nb] = p3
        r2, x = residual(P[2], J)
        expect1 = defaultdict(float)
        for coef, Jf in zip(x, J):
            for key, v in deriv(Jf).items():
                expect1[key] += 0.5 * coef * v
        for key, v in T_state().items():
            expect1[key] += 0.5 * p3 * 2 / 2 * v  # T coefficient = (3/c) * pole3 = pole3 / 2
        r1 = residual(sub(P[1], expect1), [])[0]
        if len(P[3]) > (1 if p3 else 0) or r2 > TOL or r1 > TOL:
            bad.append((na, nb, round(r2, 6), round(r1, 6)))
    return all(chk) and not bad, {
        "su2_action": chk,
        "gram": gram,
        "bad": bad,
        "sizes": {k_: len(v) for k_, v in fields.items()},
    }


def check_cocycle(vectors):
    for n in vectors:
        for m in vectors:
            h = dot2(n, m)
            w = (sum(x * x for x in n) // 2) * (sum(x * x for x in m) // 2)
            if eps(n, m) * eps(m, n) != (-1) ** ((h + w) % 2):
                return False
    return True


def current_blocks(code, d):
    """Blocks j with the word (2e_j; 2e_j)."""
    out = []
    for j in range(d):
        w = [0] * (2 * d)
        w[j] = w[d + j] = 2
        if tuple(w) in code:
            out.append(j + 1)
    return out


def supports(code, d):
    res = []
    for sign in (1, -1):
        edges = set()
        for i, j in itertools.combinations(range(d), 2):
            for v in (1, 3):
                a = [0] * d
                a[i], a[j] = 1, v
                if tuple(a + [sign * x % 4 for x in a]) in code:
                    edges.add((i + 1, j + 1))
        res.append(sorted(edges))
    return res


def verdict(pairs, blocks):
    return all(p[0] in blocks or p[1] in blocks for p in pairs)


def block_theta():
    """T[a][b]: (CUT+1) x (CUT+1) integer array, coefficient of q^(m/16) qbar^(n/16)."""
    T = [[np.zeros((CUT + 1, CUT + 1), dtype=np.int64) for _ in range(4)] for _ in range(4)]
    rng = range(-8, 9)
    pts = {a: [] for a in range(4)}
    for X in itertools.product(rng, repeat=3):
        # X = 2x. X in a(1,1,1) + 2 D3: X_i = a mod 2 all i, and (X - a g)/2 in D3.
        for a in range(4):
            Y = [X[i] - a for i in range(3)]
            if all(v % 2 == 0 for v in Y) and sum(v // 2 for v in Y) % 2 == 0:
                pts[a].append(X)
    for a, b in itertools.product(range(4), repeat=2):
        for X in pts[a]:
            for Y in pts[b]:
                m = sum((X[i] + Y[i]) ** 2 for i in range(3))
                n = sum((X[i] - Y[i]) ** 2 for i in range(3))
                if m <= CUT and n <= CUT:
                    T[a][b][m, n] += 1
    return T


def mul(A, B):
    """Product of two truncated two-variable series."""
    out = np.zeros_like(A)
    for i, j in zip(*np.nonzero(A)):
        out[i:, j:] += A[i, j] * B[: CUT + 1 - i, : CUT + 1 - j]
    return out


def eta_power(d):
    """eta^{3d} as a series in q^(1/16): q^{d/8} prod (1 - q^n)^{3d}."""
    s = np.zeros(CUT + 1, dtype=np.int64)
    s[0] = 1
    for n in range(1, CUT // 16 + 1):
        for _ in range(3 * d):
            t = s.copy()
            t[16 * n :] -= s[: CUT + 1 - 16 * n]
            s = t
    out = np.zeros(CUT + 1, dtype=np.int64)
    out[2 * d :] = s[: CUT + 1 - 2 * d]
    return out


def ramond_shift(code, d):
    q = lambda w: sum(w[i] * w[d + i] for i in range(d)) % 4
    beta = lambda u, v: sum(u[i] * v[d + i] + u[d + i] * v[i] for i in range(d)) % 4
    for bits in itertools.product((0, 2), repeat=2 * d):
        if all(beta(bits, c) == q(c) for c in code):
            return bits
    raise ValueError("no shift")


def z11(code, d, T, cache):
    q = lambda w: sum(w[i] * w[d + i] for i in range(d)) % 4
    nu = ramond_shift(code, d)
    num = np.zeros((CUT + 1, CUT + 1), dtype=np.int64)
    for c in code:
        lab = tuple(sorted(((c[i] + nu[i]) % 4, (c[d + i] + nu[d + i]) % 4) for i in range(d)))
        if lab not in cache:
            P = T[lab[0][0]][lab[0][1]]
            for a, b in lab[1:]:
                P = mul(P, T[a][b])
            cache[lab] = P
        num += (1 if q(c) == 0 else -1) * cache[lab]
    E = eta_power(d)
    EE = np.outer(E, E)
    lead = 2 * d  # eta^{3d} starts at q^{d/8} = q^{2d/16}
    K = num[lead, lead] // EE[lead, lead]
    constant = np.array_equal(num, K * EE)
    return int(K), constant, num


def _exact(code, d, K):
    import sympy as sp

    A, B, C, u1, w1 = sp.symbols("A B C u1 w1")
    Ab, Bb, Cb, u1b, w1b = sp.symbols("Ab Bb Cb u1b w1b")

    def g_sym(val, sgn, bar=False):
        vA, vB, vC, vu, vw = (Ab, Bb, Cb, u1b, w1b) if bar else (A, B, C, u1, w1)
        r = val % 4
        k = (val - r) // 4
        if r == 0:
            return vA if sgn == 1 else (sgn ** abs(k)) * vC
        if r == 2:
            return vB if sgn == 1 else sp.Integer(0)
        if r == 1:
            return vu if sgn == 1 else (sgn ** abs(k)) * vw
        return vu if sgn == 1 else (sgn ** abs(k + 1)) * vw

    def f1d_sym(a, b, s1, s2):
        sgn = s1 * s2
        return g_sym(a + b, sgn, False) * g_sym(a - b, sgn, True) + s1 * g_sym(a + b + 2, sgn, False) * g_sym(
            a - b + 2, sgn, True
        )

    def build_symbolic_blocks():
        T = [
            [
                sp.expand(
                    sp.Rational(1, 4) * sum(f1d_sym(a, b, s1, s2) ** 3 for s1 in (1, -1) for s2 in (1, -1))
                )
                for b in range(4)
            ]
            for a in range(4)
        ]
        assert T[0][0] == sp.expand(
            sp.Rational(1, 2) * (A**3 * Ab**3 + 3 * A * Ab * B**2 * Bb**2 + C**3 * Cb**3)
        )
        assert T[2][2] == sp.expand(
            sp.Rational(1, 2) * (A**3 * Ab**3 + 3 * A * Ab * B**2 * Bb**2 - C**3 * Cb**3)
        )
        assert T[0][2] == sp.expand(sp.Rational(1, 2) * B * Bb * (3 * A**2 * Ab**2 + B**2 * Bb**2))
        assert T[1][1] == sp.expand(sp.Rational(1, 2) * Ab * B * (3 * A**2 * Bb**2 + Ab**2 * B**2))
        assert T[1][3] == sp.expand(sp.Rational(1, 2) * A * Bb * (A**2 * Bb**2 + 3 * Ab**2 * B**2))
        assert T[0][1] == sp.expand(2 * (u1**3 * u1b**3 + w1**3 * w1b**3))
        assert T[1][2] == sp.expand(2 * (u1**3 * u1b**3 - w1**3 * w1b**3))
        return T

    JACOBI_RELS = [
        2 * u1**4 - (A**3 * B + A * B**3),
        2 * w1**4 - (A**3 * B - A * B**3),
        2 * u1**2 * w1**2 - A * B * C**2,
        C**4 - (A**4 - B**4),
        2 * u1b**4 - (Ab**3 * Bb + Ab * Bb**3),
        2 * w1b**4 - (Ab**3 * Bb - Ab * Bb**3),
        2 * u1b**2 * w1b**2 - Ab * Bb * Cb**2,
        Cb**4 - (Ab**4 - Bb**4),
    ]

    def exact_numerator(code, d, T):
        q = lambda w: sum(w[i] * w[d + i] for i in range(d)) % 4
        nu = ramond_shift(code, d)
        cache = {}
        num = sp.Integer(0)
        for c in code:
            lab = tuple(sorted(((c[i] + nu[i]) % 4, (c[d + i] + nu[d + i]) % 4) for i in range(d)))
            if lab not in cache:
                P = sp.Integer(1)
                for a, b in lab:
                    P *= T[a][b]
                cache[lab] = sp.expand(P)
            num += (1 if q(c) == 0 else -1) * cache[lab]
        return sp.expand(num)

    basis = sp.groebner(JACOBI_RELS, u1, w1, C, u1b, w1b, Cb, A, B, Ab, Bb, domain="QQ")
    num = exact_numerator(code, d, build_symbolic_blocks())
    diff = basis.reduce(sp.expand(num - K * (u1 * w1 * C * u1b * w1b * Cb) ** d))[1]
    return {"proportional_mod_jacobi": bool(diff == 0), "remainder": str(diff)[:600]}


def orbit_size(gens, code, d):
    stabilizer = 0
    for perm in itertools.permutations(range(d)):
        for actions in itertools.product(range(4), repeat=d):
            indices = [(i + (action % 2) * d, (-1) ** (action // 2)) for i, action in zip(perm, actions)]
            indices += [((i + d) % (2 * d), sign) for i, sign in indices]
            if all(tuple(sign * g[i] % 4 for i, sign in indices) in code for g in gens):
                stabilizer += 1
    return math.factorial(d) * 4**d // stabilizer


def shadow(code, d):
    nu = ramond_shift(code, d)
    return {
        tuple((i + j) % 4 for i, j in zip(w, nu)): 1 - sum(w[i] * w[d + i] for i in range(d)) % 4
        for w in code
    }


def span(words):
    require(all(set(s) <= set("0123") for s in words), "Use quaternary words.")
    gens = [tuple(map(int, s)) for s in words]
    n = len(gens[0])
    require(
        n in (4, 8) and all(len(g) == n for g in gens),
        "Supply equal-length quaternary strings of length 4 or 8.",
    )
    d = n // 2
    code = {(0,) * n}
    for g in gens:
        code = {tuple((x + k * y) % 4 for x, y in zip(w, g)) for w in code for k in range(4)}
        require(len(code) <= 4**d, "Too many codewords for a self-dual code.")
    q = lambda w: sum(w[i] * w[d + i] for i in range(d)) % 4
    isotropic = all(
        sum(u[i] * v[i + d] + u[i + d] * v[i] for i in range(d)) % 4 == 0 for u in gens for v in gens
    )
    dual = isotropic and len(code) == 4**d
    odd = any(q(w) == 2 for w in code)
    return gens, n, d, code, dual, odd


def compute(data, mode):
    gens, n, d, code, dual, odd = span(data["generators"])
    blocks = current_blocks(code, d)
    sides = supports(code, d)
    out = {"self_dual": dual, "odd_word": odd, "size": len(code), "current_blocks": blocks, "sides": []}
    if mode == "replay":
        out["orbit_size"] = orbit_size(gens, code, d)
        if "against" in data:
            _, n2, _, second, dual2, odd2 = span(data["against"])
            require(
                n == n2 and dual and odd and dual2 and odd2,
                "Comparisons require two odd self-dual codes of equal length.",
            )
            x, y = shadow(code, d), shadow(second, d)
            out["ns_overlap"] = len(code & second)
            out["ramond_supertrace"] = sum(x[k] * y[k] for k in x.keys() & y.keys())
    if not (dual and odd):
        require(mode == "replay", "Requires an odd self-dual code.")
        return out
    for sign, pairs in zip((1, -1), sides):
        matching = sorted(v for e in pairs for v in e) == list(range(1, d + 1))
        row = {
            "side": "left" if sign == 1 else "right",
            "matched": matching,
            "pairs": list(map(list, pairs)),
            "su2_on_every_pair": matching and verdict(pairs, blocks),
        }
        if mode == "n4_closure":
            checks = []
            for j, k in pairs:
                mom = pair_momenta(code, d, j - 1, k - 1, sign)
                roots = root_coords(code, d, j - 1, k - 1, sign)
                G = paper_G(mom)
                vectors = mom + [
                    tuple(s * 2 if i == c else 0 for i in range(6)) for c in roots for s in (1, -1)
                ]
                ok = len(G) == 32 and is_N1(G)
                checks.append(
                    {
                        "pair": [j, k],
                        "cocycle": check_cocycle(vectors),
                        "N1": ok,
                        "root_coordinates": roots,
                        "N4_coordinates": [c for c in roots if ok and n4_closure(G, c)[0]],
                    }
                )
            row["ope"] = checks
        out["sides"].append(row)
    if mode.startswith("witten"):
        K, constant, num = z11(code, d, block_theta(), {})
        out.update(
            index_candidate=K,
            numerator_q16=[[int(i), int(j), int(num[i, j])] for i, j in zip(*np.nonzero(num))],
            constant_through_weight_3=bool(constant),
            ramond_shift=list(ramond_shift(code, d)),
        )
        if mode.endswith("_exact"):
            out.update(_exact(code, d, K))
    return out


def route(mode):
    words = vector({"type": "string", "pattern": "^(?:[0-3]{4}|[0-3]{8})$", "maxLength": 8}, 1, 8)
    fields = {"generators": words}
    sample = {"generators": ["1111", "0022", "0202"]}
    if mode == "replay":
        fields["against"] = words
        sample["against"] = ["0011", "1302"]
    return (
        "code_" + mode,
        "Odd self-dual Z4 code supplied as generator words. Block numbers start at 1. "
        + mode.replace("_", " "),
        schema(fields, "generators"),
        lambda data: compute(data, mode),
        sample,
    )


ROUTES = {
    "code_boundaries_" + mode: route(mode)
    for mode in ("n4_closure", "n4_test", "replay", "witten_index", "witten_index_exact")
}

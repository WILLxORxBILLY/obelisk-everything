"""Section 41: the open p = 7 lengths have no local obstruction.  For a length m, find one short list
A (7 entries, all divisible by 7) such that  sum_B b^j = (m/7) sum_A a^j  (j = 1..6) has a non-singular
solution B of length m over the positive reals and over Q_p for EVERY prime p.
Method: section 40 (41-or-fewer free integer entries + the 6 Hensel-certified, distinct roots of the
residual polynomial), generalized to any m:
- p = 3: joint search over every class split allowed by the cube-root law (b16_local3c.splits), up to
  the symmetries x -> +-x + c, which permute the classes;
- p = 2: joint search over every parity split allowed by  m * a_even = 7 * b_even  (mod 64);
- p = 5: joint search over every class split mod 5 allowed by 7 F_B(z) = m F_A(z) mod (1 - z)^7 at a\n  fifth root of unity z (when 5 divides m this makes every class count of B a multiple of 5);\n- A combined by CRT (mod 3^14, mod 2^18, mod 5^12, 0 mod 7); every certificate re-checked on it;
- every prime 5 <= p < P0(m) certified explicitly, where P0 is the point from which Weil's bound gives
  p^(m-6) - 5^m p^(m/2) points mod p, more than the 5^m p^5 points with at most 5 distinct
  coordinates (so one with 6 distinct coordinates exists and lifts, the Jacobian minor 6!V being a unit);
- real: squarefree residual polynomial with 6 positive real roots, positive free entries.
For m < 42 this does NOT give a collision (no local-global theorem applies there); it shows that
forcing such an m needs a global argument."""
import random, json, math, sys, itertools
from fractions import Fraction as Fr
sys.path.insert(0, '.')
from b16_local3c import splits as split3

def vp(n, p):
    if n == 0: return 10**9
    n = abs(n); v = 0
    while n % p == 0: n //= p; v += 1
    return v
def ev(F, x):
    r = 0
    for a in F: r = r * x + a
    return r
def newton_poly(pw):
    e = [Fr(1)]
    for k in range(1, 7): e.append(sum((-1)**(i - 1) * e[k - i] * pw[i] for i in range(1, k + 1)) / k)
    return [(-1)**k * e[k] for k in range(7)]
class Sys:
    def __init__(self, m, A): self.m = m; self.A = A; self.N = [None] + [Fr(m, 7) * sum(a**j for a in A) for j in range(1, 7)]
    def residual(self, Bf): return newton_poly([None] + [self.N[j] - sum(x**j for x in Bf) for j in range(1, 7)])
def int_monic(c, p):
    if any(x.denominator % p == 0 for x in c): return None
    L = 1
    for x in c: L = L * x.denominator // math.gcd(L, x.denominator)
    return [int(x * L) for x in c]
def padic_roots(F, p, maxk=60):
    G = [a * (6 - i) for i, a in enumerate(F[:-1])]; found = []
    stack = [(r, 1) for r in range(p) if ev(F, r) % p == 0]
    while stack:
        r, k = stack.pop()
        vf, vg = vp(ev(F, r), p), vp(ev(G, r), p)
        if vg < k and vf > 2 * vg: found.append(r); continue
        if k >= maxk: return None
        for t in range(p):
            r2 = r + t * p**k
            if vp(ev(F, r2), p) >= k + 1: stack.append((r2, k + 1))
    return found
def lift(F, r, p, prec):
    G = [a * (6 - i) for i, a in enumerate(F[:-1])]; q = p**(prec + 20); x = r
    for _ in range(14):
        fx, gx = ev(F, x), ev(G, x); vg = vp(gx, p)
        if fx % p**vg: return None
        x = (x - (fx // p**vg) * pow(gx // p**vg, -1, q)) % q
    return x
def certify(S, Bf, p, prec=60):
    F = int_monic(S.residual(Bf), p)
    if F is None: return None
    rs = padic_roots(F, p)
    if rs is None or len(rs) != 6: return None
    G = [a * (6 - i) for i, a in enumerate(F[:-1])]
    xs = [lift(F, r, p, prec) for r in rs]
    if None in xs: return None
    for x in xs:
        if not (vp(ev(F, x), p) >= prec and vp(ev(F, x), p) > 2 * vp(ev(G, x), p)): return None
    sep = max(vp(ev(G, x), p) for x in xs)
    for i in range(6):
        for k in range(i):
            if vp(xs[i] - xs[k], p) >= prec - sep: return None
    B = Bf + xs; q = p**(prec - sep)
    for j in range(1, 7):
        t = S.N[j]; tq = t.numerator * pow(t.denominator, -1, q) % q
        if (sum(pow(b, j, q) for b in B) - tq) % q: return None
    if all(b % p == 0 for b in B): return None
    return {"free": Bf, "roots": [x % q for x in xs], "checked_mod": f"{p}^{prec - sep}"}
def fast_split_mod_p(S, Bf, p):
    """p >= 11: does the residual polynomial have 6 distinct roots mod p?  (then Hensel lifts each)"""
    pw = [None] + [(S.N[j].numerator * pow(S.N[j].denominator, -1, p) - sum(pow(x, j, p) for x in Bf)) % p for j in range(1, 7)]
    e = [1]
    for k in range(1, 7): e.append(sum((-1)**(i - 1) * e[k - i] * pw[i] for i in range(1, k + 1)) * pow(k, -1, p) % p)
    F = [(-1)**k * e[k] % p for k in range(7)]
    return sum(1 for r in range(p) if ev(F, r) % p == 0) == 6

def canon3(a, b):
    best = None
    for s in itertools.permutations(range(3)):
        key = (tuple(a[s[i]] for i in range(3)), tuple(b[s[i]] for i in range(3)))
        if best is None or key < best: best = key
    return best
def joint(p, m, structures, rng_bits, budget, seed):
    rng = random.Random(seed); R = p**rng_bits
    draw = lambda c: p * rng.randrange(R) + c
    for a, b, holes in structures:
        for t in range(budget):
            A = [draw(c) for c in range(p) for _ in range(a[c])]
            Bf = [draw(c) for c in range(p) for _ in range(b[c] - holes[c])]
            c = certify(Sys(m, A), Bf, p)
            if c: return A, Bf, (a, b, holes, t)
    return None
def hole_options(b):
    occ = [c for c in range(len(b)) if b[c] > 0]
    opts = []
    for hs in itertools.product(range(7), repeat=len(b)):
        if sum(hs) == 6 and all(hs[c] <= b[c] for c in range(len(b))) and all(hs[c] >= 1 for c in occ if b[c] >= 2):
            opts.append(hs)
    opts.sort(key=lambda hs: max(hs))            # spread holes first
    return opts[:3]
def structures_divisible(p, m):
    """p | m: every target is 0 mod p, so (Vandermonde mod p) every class count of B is a multiple of p.
    B structures: such count vectors, up to x -> a x + c; A drawn uniformly (counts None)."""
    out = set()
    def comps(n, k):
        if k == 1: yield (n,); return
        for i in range(0, n + 1, p):
            for rest in comps(n - i, k - 1): yield (i,) + rest
    for b in comps(m, p):
        imgs = [tuple(b[(a * r + c) % p] for r in range(p)) for a in range(1, p) for c in range(p)]
        out.add(min(imgs))
    res = []
    for b in sorted(out, key=lambda b: -sum(1 for x in b if x)):
        for hs in hole_options(b): res.append((None, b, hs))
    return res
def joint_A_free(p, m, structures, rng_bits, budget, seed):
    rng = random.Random(seed); R = p**rng_bits
    draw = lambda c: p * rng.randrange(R) + c
    for _, b, holes in structures:
        for t in range(budget):
            A = [rng.randrange(p**(rng_bits + 1)) for _ in range(7)]
            Bf = [draw(c) for c in range(p) for _ in range(b[c] - holes[c])]
            c = certify(Sys(m, A), Bf, p)
            if c: return A, Bf, (None, b, holes, t)
    return None
def digits5(f, n=7):
    """residue of f(z) = sum f_r z^r in Z[z5] modulo (1 - z)^n, as base-(1-z) digits"""
    f = list(f); out = []
    for _ in range(n):
        d = sum(f) % 5; out.append(d); f[0] -= d
        k = sum(f) // 5; g = [c - k for c in f]          # subtract k * Phi_5, then divide by (1 - z)
        h, acc = [], 0
        for i in range(4): acc += g[i]; h.append(acc)
        assert acc + g[4] == 0
        f = h + [0]
    return tuple(out)
def splits5(m):
    """class counts (a, b) mod 5 with 7 F_B(z) = m F_A(z) mod (1 - z)^7 (the law of 2e at z = e^(2 pi i/5)),
    up to x -> u x + c, not all of A and B in one class"""
    def comps(n, k):
        if k == 1: yield (n,); return
        for i in range(n + 1):
            for rest in comps(n - i, k - 1): yield (i,) + rest
    keyB = {}
    for b in comps(m, 5): keyB.setdefault(digits5([7 * x for x in b]), []).append(b)
    out = set()
    for a in comps(7, 5):
        for b in keyB.get(digits5([m * x for x in a]), []):
            if any(a[r] == 7 and b[r] == m for r in range(5)): continue
            imgs = [(tuple(a[(u * r + c) % 5] for r in range(5)), tuple(b[(u * r + c) % 5] for r in range(5))) for u in range(1, 5) for c in range(5)]
            out.add(min(imgs))
    return sorted(out, key=lambda ab: -sum(1 for x in ab[1] if x))
def crt(rs, ms):
    x, M = 0, 1
    for r, mo in zip(rs, ms): x += M * ((r - x) * pow(M, -1, mo) % mo); M *= mo
    return x % M
def weil_P0(m):
    p = 7
    while not ((m / 2 - 6) * math.log(p) > m * math.log(5) + math.log(2)): p += 1
    return p

def run(m, log):
    out = {"m": m}
    sp = sorted(set(canon3(a, b) for a, b in split3(m, 7)))
    s3 = [(a, b, hs) for a, b in sp for hs in hole_options(b)]
    par = sorted(set(min(((ae, 7 - ae), (be, m - be)), ((7 - ae, ae), (m - be, be))) for ae in range(1, 7) for be in range(m + 1) if (m * ae - 7 * be) % 64 == 0))
    s2 = [(a, b, hs) for a, b in par for hs in hole_options(b)]
    log(f"m={m}: {len(sp)} class splits mod 3 (up to symmetry), {len(par)} parity splits; trying {len(s3)} and {len(s2)} structures")
    r3 = joint(3, m, s3, 10, 20000, 1); r2 = joint(2, m, s2, 16, 20000, 7)
    if not r3 or not r2:
        log(f"m={m}: joint search found no {'3' if not r3 else '2'}-adic certificate in the budget"); out["result"] = "joint search failed"; return out
    log(f"m={m}: 3-adic certificate with split A{r3[2][0]} B{r3[2][1]} holes {r3[2][2]} after {r3[2][3]+1} samples; 2-adic with A{r2[2][0]} B{r2[2][1]} holes {r2[2][2]} after {r2[2][3]+1}")
    sp5 = splits5(m)
    s5 = [(a, b, hs) for a, b in sp5 for hs in hole_options(b)[:2]]
    r5 = joint(5, m, s5, 8, 10000, 5)
    if not r5:
        log(f"m={m}: joint 5-adic search found no certificate"); out["result"] = "joint search failed"; return out
    log(f"m={m}: {len(sp5)} class splits mod 5 allowed by the law at a fifth root of unity (up to symmetry); 5-adic certificate with A{r5[2][0]} B{r5[2][1]} holes {r5[2][2]} after {r5[2][3]+1} samples")
    rs = [r3[0], r2[0], r5[0]]
    mods = [3**14, 2**18, 5**12]
    A = [crt([x[i] % mo for x, mo in zip(rs, mods)] + [0], mods + [7]) for i in range(7)]
    S = Sys(m, A); out["A"] = A
    c3, c2 = certify(S, r3[1], 3), certify(S, r2[1], 2)
    assert c3 and c2, "certificate lost in CRT"
    out["2"], out["3"] = c2, c3
    if True:
        c5 = certify(S, r5[1], 5); assert c5, "5-adic certificate lost in CRT"; out["5"] = c5
    P0 = weil_P0(m)
    primes = [p for p in range(5, P0) if all(p % q for q in range(2, int(p**.5) + 1))]
    rng = random.Random(2026 + m); worst = 0
    for p in primes:
        if str(p) in out: continue
        found = None
        for t in range(2000000):
            Bf = [rng.randrange(p**8) for _ in range(m - 6)]
            if p >= 11 and not fast_split_mod_p(S, Bf, p): continue
            c = certify(S, Bf, p)
            if c: found = c; worst = max(worst, t + 1); break
        assert found, (m, p)
        out[str(p)] = found
    log(f"m={m}: every prime 5 <= p < {P0} certified ({len(primes)} primes, at most {worst} samples for one prime); p >= {P0} by the Weil count")
    import mpmath, sympy
    mpmath.mp.dps = 60
    Smax = max(A); As = [mpmath.mpf(a) / Smax for a in A]
    Nt = [None] + [mpmath.mpf(m) / 7 * sum(a**j for a in As) for j in range(1, 7)]
    srt = sorted(As); ok_real = False
    for attempt in range(40):
        rr = random.Random(attempt)
        x = [srt[i % 7] * (1 + mpmath.mpf(rr.uniform(-.03, .03))) + mpmath.mpf(rr.uniform(.001, .01)) for i in range(m)]
        lam = mpmath.mpf(10)**-6; r = [mpmath.mpf(1)]
        try:
            for it in range(300):
                r = [sum(xi**j for xi in x) - Nt[j] for j in range(1, 7)]
                if max(abs(v) for v in r) < mpmath.mpf(10)**-50: break
                J = mpmath.matrix([[j * xi**(j - 1) for xi in x] for j in range(1, 7)])
                dx = J.T * mpmath.lu_solve(J * J.T + lam * mpmath.eye(6), mpmath.matrix(r))
                xn = [xi - dx[i] for i, xi in enumerate(x)]
                rn = [sum(xi**j for xi in xn) - Nt[j] for j in range(1, 7)]
                if max(abs(v) for v in rn) < max(abs(v) for v in r): x, lam = xn, lam / 10
                else: lam *= 10
        except ZeroDivisionError:
            continue
        if max(abs(v) for v in r) > mpmath.mpf(10)**-40 or min(x) <= 0: continue
        order = sorted(range(m), key=lambda i: x[i])
        holes = set(order[(2 * k + 1) * m // 12] for k in range(6))
        free = [Fr(int(mpmath.nint(x[i] * 10**30)), 10**30) * Smax for i in range(m) if i not in holes]
        c = S.residual(free)
        X = sympy.Symbol('X')
        Pz = sympy.Poly([sympy.Rational(v.numerator, v.denominator) for v in c], X)
        sq = sympy.degree(sympy.gcd(Pz, Pz.diff(X))) == 0
        npos = int(Pz.count_roots(0, sympy.oo))
        if sq and npos == 6 and all(v > 0 for v in free):
            ok_real = True
            out["real"] = {"free_over_maxA_times_1e30": [int(mpmath.nint(x[i] * 10**30)) for i in range(m) if i not in holes], "squarefree": sq, "positive_real_roots": npos}
            break
    log(f"m={m}: real positive non-singular solution certified: {ok_real}")
    weil = all((m - 6) * math.log(p) > m * math.log(5) + math.log(p**(m / 2) + p**5) for p in range(P0, P0 + 100000))
    out["weil_P0"] = P0; out["weil_ok"] = weil
    out["result"] = "no local obstruction" if (ok_real and weil) else "incomplete"
    log(f"m={m}: RESULT: {out['result']}")
    return out

if __name__ == "__main__":
    m = int(sys.argv[1])
    f = open(f"b16_open_local_m{m}.out", "w")
    def log(s): print(s, flush=True); f.write(s + "\n"); f.flush()
    res = run(m, log)
    json.dump(res, open(f"b16_open_local_m{m}.json", "w"))

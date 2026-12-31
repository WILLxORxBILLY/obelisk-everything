"""Section 40: the hypotheses of Wooley's Theorem 1.1 (arXiv:2201.02699) for length 47 at p = 7, for one
explicit short list A (7 entries, all divisible by 7).  The long list B (47 entries) must solve
      sum_B b^j = n_j := (47/7) * sum_A a^j      (j = 1..6)
non-singularly over Q_p for every prime p, and over the positive reals.
Certificate at a prime p: 41 integers ("free" entries); the other 6 entries are the roots of the
degree-6 polynomial whose power sums are the exact residual n_j - sum_free b^j (Newton's identities).
All 6 roots are found in Z_p, certified by Hensel's lemma (v(F(x)) > 2 v(F'(x))), lifted to p^60 and
shown pairwise distinct.  So B solves the system exactly in Z_p, with 6 distinct coordinates (Jacobian
rank 6: non-singular) and a p-adic unit among its entries (primitive).
A is found by a joint search: A is free at each prime, so A is drawn together with the free entries
inside the class structure the moment law forces (p = 3: A and B fill 27 + 27 places in two classes,
because 47 + 7 = 54 = 2 * 27; p = 2: A splits 4 + 3 and B splits 36 + 11 by parity, from 7*36 - 47*4 = 64).
A certificate stays valid when A moves by a high power of p, so the final A is put together by CRT
(mod 3^14, mod 2^18, and 0 mod 7) and every certificate is re-checked on that final A.
Real part: 41 rational free entries, and the residual polynomial has 6 distinct positive real roots,
counted exactly (squarefree check and Sturm count).  p >= 79: the Weil count of section 39c."""
import random, json, math, sys
from fractions import Fraction as Fr

M_LEN, N_LEN = 47, 7
def vp(n, p):
    if n == 0: return 10**9
    n = abs(n); v = 0
    while n % p == 0: n //= p; v += 1
    return v
def ev(F, x):
    r = 0
    for a in F: r = r * x + a
    return r
def targets(A): return [None] + [Fr(M_LEN, N_LEN) * sum(a**j for a in A) for j in range(1, 7)]
def newton_poly(pw):                      # power sums p_1..p_6 -> monic coefficients x^6 .. x^0
    e = [Fr(1)]
    for k in range(1, 7): e.append(sum((-1)**(i - 1) * e[k - i] * pw[i] for i in range(1, k + 1)) / k)
    return [(-1)**k * e[k] for k in range(7)]
def residual_poly(A, Bf):
    N = targets(A)
    return newton_poly([None] + [N[j] - sum(x**j for x in Bf) for j in range(1, 7)])
def int_monic(c, p):
    """monic poly with p-integral coefficients times a p-adic unit -> integer poly; None if not p-integral"""
    if any(x.denominator % p == 0 for x in c): return None
    L = 1
    for x in c: L = L * x.denominator // math.gcd(L, x.denominator)
    return [int(x * L) for x in c]
def padic_roots(F, p, maxk=60):
    G = [a * (len(F) - 1 - i) for i, a in enumerate(F[:-1])]; found = []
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
def lift(F, r, p, prec=60):
    G = [a * (len(F) - 1 - i) for i, a in enumerate(F[:-1])]; q = p**(prec + 20); x = r
    for _ in range(14):
        fx, gx = ev(F, x), ev(G, x); vg = vp(gx, p)
        if fx % p**vg: return None
        x = (x - (fx // p**vg) * pow(gx // p**vg, -1, q)) % q
    return x
def certify(A, Bf, p, prec=60):
    """exact p-adic certificate, or None"""
    F = int_monic(residual_poly(A, Bf), p)
    if F is None: return None
    rs = padic_roots(F, p)
    if rs is None or len(rs) != 6: return None
    G = [a * (6 - i) for i, a in enumerate(F[:-1])]
    xs = [lift(F, r, p, prec) for r in rs]
    if None in xs: return None
    for x in xs:                                   # Hensel at the lifted point
        if not (vp(ev(F, x), p) >= prec and vp(ev(F, x), p) > 2 * vp(ev(G, x), p)): return None
    sep = max(vp(ev(G, x), p) for x in xs)
    for i in range(6):                             # the Hensel discs are disjoint: 6 distinct roots
        for k in range(i):
            if vp(xs[i] - xs[k], p) >= prec - sep: return None
    B = Bf + xs; q = p**(prec - sep)
    N = targets(A)
    for j in range(1, 7):                          # direct re-check of the six equations
        t = N[j]; tq = t.numerator * pow(t.denominator, -1, q) % q
        if (sum(pow(b, j, q) for b in B) - tq) % q: return None
    if all(b % p == 0 for b in B): return None     # primitive
    return {"free": Bf, "roots_mod_p^%d" % (prec - sep): [x % q for x in xs], "checked_mod": f"{p}^{prec - sep}"}

def joint_search(p, seed, Acls, Bcls, holes, rng_bits, T):
    rng = random.Random(seed); R = p**rng_bits
    draw = lambda c: p * rng.randrange(R) + c
    for t in range(T):
        A = [draw(c) for c, k in Acls for _ in range(k)]
        Bf = [draw(c) for c, k in Bcls for _ in range(k - holes.get(c, 0))]
        if certify(A, Bf, p): yield A, Bf, t

def crt(rs, ms):
    x, M = 0, 1
    for r, m in zip(rs, ms):
        x += M * ((r - x) * pow(M, -1, m) % m); M *= m
    return x % M

if __name__ == "__main__":
    out = {}
    M3, M2 = 3**14, 2**18
    gen3 = joint_search(3, 1, [(1, 2), (2, 5)], [(1, 25), (2, 22)], {1: 3, 2: 3}, 10, 10**6)
    gen2 = joint_search(2, 7, [(0, 4), (1, 3)], [(0, 36), (1, 11)], {0: 3, 1: 3}, 16, 10**6)
    done = False
    for A3, Bf3, t3 in gen3:
        A2, Bf2, t2 = next(gen2)
        A = sorted(crt([a3 % M3, a2 % M2, 0], [M3, M2, 7]) for a3, a2 in zip(A3, A2))
        # the pairing of entries must keep each entry's own residues: rebuild unsorted, then sort
        A = [crt([a3 % M3, a2 % M2, 0], [M3, M2, 7]) for a3, a2 in zip(A3, A2)]
        c3, c2 = certify(A, Bf3, 3), certify(A, Bf2, 2)
        print(f"3-adic hit at sample {t3}, 2-adic hit at sample {t2}; certificates on the combined A: p=3 {bool(c3)}, p=2 {bool(c2)}", flush=True)
        if c3 and c2:
            out[3], out[2] = c3, c2; done = True; break
    assert done
    print("A =", A, " (all divisible by 7:", all(a % 7 == 0 for a in A), ")", flush=True)
    primes = [p for p in range(5, 74) if all(p % q for q in range(2, int(p**.5) + 1))]
    rng = random.Random(2026)
    for p in primes:
        found = None
        for t in range(400000):
            Bf = [rng.randrange(p**8) for _ in range(41)]
            c = certify(A, Bf, p)
            if c: found = (c, t); break
        assert found, p
        out[p] = found[0]
        print(f"p={p:2d}: certificate after {found[1] + 1} samples, checked mod {found[0]['checked_mod']}", flush=True)
    # real, positive, non-singular solution (exact: squarefree + Sturm count of the residual polynomial)
    import mpmath, sympy
    mpmath.mp.dps = 60
    S = max(A); As = [mpmath.mpf(a) / S for a in A]
    Nt = [None] + [mpmath.mpf(M_LEN) / N_LEN * sum(a**j for a in As) for j in range(1, 7)]
    srt = sorted(As)
    x = [srt[min(6, (i * 7) // 47)] * (1 + mpmath.mpf(i % 7 - 3) / 50) + mpmath.mpf(1) / 100 for i in range(47)]
    for it in range(80):
        r = [sum(xi**j for xi in x) - Nt[j] for j in range(1, 7)]
        if max(abs(v) for v in r) < mpmath.mpf(10)**-50: break
        J = mpmath.matrix([[j * xi**(j - 1) for xi in x] for j in range(1, 7)])
        dx = J.T * mpmath.lu_solve(J * J.T, mpmath.matrix(r))
        x = [xi - dx[i] for i, xi in enumerate(x)]
    assert min(x) > 0
    order = sorted(range(47), key=lambda i: x[i])
    holes = set(order[i] for i in (3, 11, 19, 27, 35, 43))
    Sfr = Fr(S)
    free = [Fr(int(mpmath.nint(x[i] * 10**30)), 10**30) * Sfr for i in range(47) if i not in holes]
    c = residual_poly(A, free)
    X = sympy.Symbol('X')
    Pz = sympy.Poly([sympy.Rational(v.numerator, v.denominator) for v in c], X)
    sqfree = sympy.degree(sympy.gcd(Pz, Pz.diff(X))) == 0
    npos = Pz.count_roots(0, sympy.oo) if hasattr(Pz, 'count_roots') else None
    allpos_free = all(v > 0 for v in free)
    out["real"] = {"free_scaled_by_maxA_numerators_over_1e30": [int(mpmath.nint(x[i] * 10**30)) for i in range(47) if i not in holes],
                   "squarefree": sqfree, "positive_real_roots": int(npos), "free_positive": allpos_free}
    print(f"real: residual polynomial squarefree {sqfree}, positive real roots {npos} of 6, free entries positive {allpos_free}", flush=True)
    ok_weil = all(47 * math.log(5) + math.log(p**23.5 + p**5) < 41 * math.log(p) for p in range(79, 100000))
    print("p >= 79 (Weil count, section 39c):", ok_weil)
    out["A"] = A; out["weil_p_ge_79"] = ok_weil
    allok = all(out[p] for p in [2, 3] + primes) and sqfree and npos == 6 and allpos_free and ok_weil
    out["all_hypotheses_certified"] = allok
    print("ALL LOCAL AND REAL HYPOTHESES CERTIFIED FOR THIS A:", allok)
    json.dump({str(k): v for k, v in out.items()}, open("b16_m47_wooley_cert.json", "w"))

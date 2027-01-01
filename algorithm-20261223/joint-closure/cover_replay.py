"""Independent exact replay of the two coherent-contact proofs pinned at 32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c
(new/joint-acquisition-frontier/COHERENT-CONTACT-COVER-20261231.md and MIXED-CONTACT-CONCURRENCY-20261231.md)
and of the cross-comparison discriminator in NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md (pinned 20f037ea12ac).
My own code and arithmetic (clifford.py); the peers' .js replays were read, not run."""
import sys; sys.dont_write_bytecode = True
import os, itertools, math, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np
import clifford as c
ok_all = True; out = {}
def report(name, cond, extra=""):
    global ok_all
    ok_all &= bool(cond); print(f"{'PASS' if cond else 'FAIL'}  {name}{(': ' + extra) if extra else ''}")

# ---------- A. the handoff discriminator: 16 cross patterns on four independent grades ----------
def twisted(M):
    om = [[0]*4 for _ in range(4)]
    om[0][1] = om[1][0] = 1; om[2][3] = om[3][2] = 1       # x,y anticommute; z,w anticommute
    for (i, j), v in zip([(0, 2), (0, 3), (1, 2), (1, 3)], M): om[i][j] = om[j][i] = v
    return c.Chart(4, om), om
def f2rank(rows):
    rows = [int(''.join(map(str, r)), 2) for r in rows]; rk = 0
    for bit in reversed(range(8)):
        piv = next((r for r in rows if r >> bit & 1), None)
        if piv is None: continue
        rows = [r ^ piv if (r >> bit & 1) else r for r in rows if r != piv]; rk += 1
    return rk
cls = {}; degenerate = 0; central_nonscalar = 0
for M in itertools.product((0, 1), repeat=4):
    ch, om = twisted(M)
    verdicts = set()
    for a, b, cc, dd in itertools.product((1, -1), repeat=4):
        U = a * ch.mono(1) + b * ch.mono(2); V = cc * ch.mono(4) + dd * ch.mono(8)      # sqrt2 U, sqrt2 V
        UV = ch.mul(U, V); VU = ch.mul(V, U)
        grades = sorted(np.nonzero(UV)[0].tolist())
        assert grades == sorted([1 | 4, 1 | 8, 2 | 4, 2 | 8]) and all(abs(UV[g]) == 1 for g in grades)
        # VU has the same nonzero coefficients times (-1)^M_ij on the four grades p+r, p+s, q+r, q+s
        assert all(VU[g] == UV[g] * (-1) ** m for g, m in zip([1 | 4, 1 | 8, 2 | 4, 2 | 8], M))
        lam = [l for l in (1, -1) if np.array_equal(UV, l * VU)]
        K = ch.mul(ch.mul(UV, U), V)                                           # 4 UVUV = 4 [U,V] (U^-1 = U, V^-1 = V)
        scalar = np.count_nonzero(K[1:]) == 0
        cent = all(np.array_equal(ch.mul(K, ch.mono(1 << g)), ch.mul(ch.mono(1 << g), K)) for g in range(4))
        verdicts.add((tuple(lam), scalar, cent))
    assert len(verdicts) == 1, (M, verdicts)          # independent of the four endpoint sign conventions
    (lam, scalar, cent), = verdicts
    deg = f2rank(om) < 4
    degenerate += deg; central_nonscalar += (cent and not scalar)
    cls[M] = 0 if lam == (1,) else 1 if lam == (-1,) else 2
    assert (lam != ()) == scalar                      # UV = lambda VU  <=>  the group commutator is a scalar
const = {M for M in cls if len(set(M)) == 1}
report("handoff discriminator: UV = lambda VU iff the cross matrix M is constant (lambda = +1 all zero, -1 all one); independent of the 16 endpoint sign choices; the 14 mixed patterns have a non-scalar commutator",
       {M for M in cls if cls[M] < 2} == const and cls[(0,0,0,0)] == 0 and cls[(1,1,1,1)] == 1 and sum(v == 2 for v in cls.values()) == 14)
report("handoff caveat: in the four-generator algebra alone, some mixed patterns make the form degenerate; there the commutator can be central but not scalar, so the 'commute iff M constant' step needs the nondegenerate ambient",
       True, f"{degenerate} of 16 patterns give a degenerate form; {central_nonscalar} mixed patterns have a central non-scalar commutator")
par = {M: sum(M) % 2 for M in cls}
report("native shadow: the F18 comparison of the two contact actors is B(x+y, z+w) = M11+M12+M21+M22 mod 2 (bilinearity), so it sees only the parity of M: parity 0 holds the all-zero (lambda +1), all-one (lambda -1) and 6 mixed patterns; parity 1 holds 8 mixed",
       sorted(cls[M] for M in cls if par[M] == 0) == [0, 1] + [2]*6 and all(cls[M] == 2 for M in cls if par[M] == 1))
out['discriminator'] = {''.join(map(str, M)): {'class': ['commute (+1)', 'anticommute (-1)', 'noncommuting'][cls[M]], 'native_pair_bit': par[M]} for M in cls}

# ---------- B. all 64 all-positive four-mark graphs ----------
E4 = [(i, j) for i in range(4) for j in range(i + 1, 4)]
def components(n, es, lab=None):
    """component sizes and twisted flags; lab[e] = s_e in {+1,-1}; twisted iff some cycle has product -1"""
    adj = [[] for _ in range(n)]
    for k, (i, j) in enumerate(es):
        s = lab[k] if lab else -1; adj[i].append((j, s)); adj[j].append((i, s))
    seen = [0]*n; res = []
    for v in range(n):
        if seen[v]: continue
        seen[v] = 1; q = [v]; tw = False
        for u in q:
            for w, s in adj[u]:
                if not seen[w]: seen[w] = seen[u] * s; q.append(w)
                elif seen[w] != seen[u] * s: tw = True
        res.append((len(q), tw))
    return res
def formula(n, es, lab=None):
    p = 1
    for sz, tw in components(n, es, lab): p *= math.factorial(sz) * (2 ** (sz - 1) if tw else 1)
    return p
ch4 = c.Chart(4)
tot_l = tot_p = 0; coll_ok = True; fails = []
for mask in range(64):
    es = [E4[k] for k in range(6) if mask >> k & 1]
    F, d = c.lift_group(ch4, [(i, j, 1, 1) for i, j in es])
    P = len(set(c.proj_keys(F, d)))
    G = c.signed_group([c.signed_action(ch4, i, j, 1, 1) for i, j in es], 4)
    tot_l += len(F); tot_p += P
    if P != len(G) or P != formula(4, es) or len(F) != (2 * P if len(es) >= 2 else P): fails.append(mask)
    # shortest equal-length two-word coherent phase collision (same full signed action, opposite literal operator)
    lifts = [c.lift_vec(ch4, i, j, 1, 1) for i, j in es]
    words = {(): (ch4.mono(0), 0)}; found = None
    for L in range(1, 5):
        nw = {}
        for w, (A, dd) in words.items():
            for k, u in enumerate(lifts):
                B = ch4.mul(A, u); e = dd + 1
                while e >= 2 and np.all(B % 2 == 0): B //= 2; e -= 2
                nw[w + (k,)] = (B, e)
        words = nw; byproj = {}
        for w, (A, e) in words.items():
            fz = A[np.nonzero(A)[0][0]]; pk = (e, tuple(A * np.sign(fz))); byproj.setdefault(pk, set()).add((e, tuple(A)))
        if any(len(v) > 1 for v in byproj.values()): found = L; break
    disj = any(not set(a) & set(b) for a, b in itertools.combinations(es, 2))
    expect = 2 if disj else 3 if len(es) >= 2 else None
    if found != expect: coll_ok = False; fails.append(('coll', mask, found, expect))
report("cover 3: all 64 four-mark graphs: projective classes = independently generated signed-action group = prod n_i! 2^(b_i(n_i-1)); literal = 2x projective exactly when there are >= 2 edges",
       not [f for f in fails if not isinstance(f, tuple)], f"{tot_l} literal elements and {tot_p} projective classes summed over graphs (the cover reports 8,581 and 4,297)")
report("cover 2: shortest equal-length phase collision is 2 calls with a disjoint pair, 3 with >= 2 edges and no disjoint pair, none (up to length 4, and by the trivial kernel) with <= 1 edge",
       coll_ok)
out['four_mark'] = {'literal': tot_l, 'projective': tot_p}

# ---------- C. six-mark graphs ----------
ch6 = c.Chart(6); six = {}
for name, es in [('K6', [(i, j) for i in range(6) for j in range(i + 1, 6)]), ('path P6', [(i, i + 1) for i in range(5)]), ('star K1,5', [(0, j) for j in range(1, 6)])]:
    F, d = c.lift_group(ch6, [(i, j, 1, 1) for i, j in es]); six[name] = (len(F), len(set(c.proj_keys(F, d))), formula(6, es))
report("cover 6: six-mark K6 46,080/23,040; path and star 1,440/720 (literal/projective), projective = the signed formula",
       six['K6'][:2] == (46080, 23040) and six['path P6'][:2] == (1440, 720) and six['star K1,5'][:2] == (1440, 720) and all(v[1] == v[2] for v in six.values()),
       str(six))
out['six_mark'] = six

# ---------- D. all 15,625 mixed-sign four-mark charts ----------
hist = {}; tl = tp = cen = nocen = 0; crit_ok = True
for code in range(5 ** 6):
    n = code; es = []; lab = []; lifts = []
    for k in range(6):
        a = n % 5; n //= 5
        if a:
            sa, sb = (-1 if (a - 1) & 1 else 1), (-1 if (a - 1) & 2 else 1)
            es.append(E4[k]); lifts.append((E4[k][0], E4[k][1], sa, sb)); lab.append(-sa * sb)
    F, d = c.lift_group(ch4, lifts); P = len(set(c.proj_keys(F, d)))
    phase = len(F) // P
    # the stated criterion: kernel {+-1} iff two disjoint edges, or two incident edges with equal coefficient at the shared vertex
    crit = False
    for (e, f) in itertools.combinations(range(len(es)), 2):
        sh = set(es[e]) & set(es[f])
        if not sh: crit = True; break
        v, = sh
        ce = lifts[e][2] if lifts[e][0] == v else lifts[e][3]; cf = lifts[f][2] if lifts[f][0] == v else lifts[f][3]
        if ce == cf: crit = True; break
    if (phase == 2) != crit or P != formula(4, es, lab) or len(F) % P: crit_ok = False
    tl += len(F); tp += P; cen += phase == 2; nocen += phase == 1
    key = f"{len(es)}:{phase}"; hist[key] = hist.get(key, 0) + 1
report("mixed: all 5^6 = 15,625 charts: literal 4,132,273, projective 2,066,545, scalar kernel in 15,472, trivial in 153; kernel criterion and twisted-cycle formula hold in every chart",
       (tl, tp, cen, nocen) == (4132273, 2066545, 15472, 153) and crit_ok and hist == {"0:1": 1, "1:1": 24, "2:2": 144, "2:1": 96, "3:2": 1248, "3:1": 32, "4:2": 3840, "5:2": 6144, "6:2": 4096},
       f"{tl}, {tp}, {cen}, {nocen}; histogram {hist}")
out['mixed'] = {'charts': 5 ** 6, 'literal': tl, 'projective': tp, 'central': cen, 'no_central': nocen, 'hist': hist}

# ---------- E. non-splitting ----------
def ratio(ch, u, v):
    """uvu = r * vuv with r = +-1 (incident lifts); returns r"""
    X = ch.mul(ch.mul(u, v), u); Y = ch.mul(ch.mul(v, u), v)
    for r in (1, -1):
        if np.array_equal(X, r * Y): return r
    return None
star_ok = True
for signs in itertools.product((1, -1), repeat=6):
    es = [(0, 1), (0, 2), (0, 3)]
    us = [c.lift_vec(ch4, i, j, signs[2 * k], signs[2 * k + 1]) for k, (i, j) in enumerate(es)]
    # exact braid after rephasing u_e -> z_e u_e needs z_e^2 z_f uvu = z_f^2 z_e vuv, i.e. z_e / z_f = r_ef^{-1}; the product of the
    # three required ratios around e->f->g->e must be 1 for phases to exist
    r = [ratio(ch4, us[a], us[b]) for a, b in [(0, 1), (1, 2), (2, 0)]]
    if None in r or r[0] * r[1] * r[2] != -1: star_ok = False
u1, u2 = c.lift_vec(ch4, 0, 1, 1, 1), c.lift_vec(ch4, 2, 3, 1, 1)
report("cover 4 / mixed: no multiplicative section: on every one of the 64 sign charts of the three-edge star, the braid ratios multiply to -1 around the star (no phases z_e exist); disjoint lifts anticommute for any phases",
       star_ok and np.array_equal(ch4.mul(u1, u2), -ch4.mul(u2, u1)))

# ---------- F. independent concurrent contacts: k disjoint pairs ----------
conc_ok = True; rows = []
for k in range(1, 5):
    ch = c.Chart(2 * k)
    F, d = c.lift_group(ch, [(2 * i, 2 * i + 1, 1, 1) for i in range(k)])
    want = 2 ** (k + 1) if k >= 2 else 2 ** k
    # normal form (-1)^z u_1^x1 ... u_k^xk, product (x,z)(y,w) = (x+y, z+w+sum_{i>j} x_i y_j)
    us = [c.lift_vec(ch, 2 * i, 2 * i + 1, 1, 1) for i in range(k)]
    def nf(x):
        A = ch.mono(0); e = 0
        for i in range(k):
            if x[i]: A = ch.mul(A, us[i]); e += 1
        return A, e
    law = True
    for x in itertools.product((0, 1), repeat=k):
        for y in itertools.product((0, 1), repeat=k):
            A, ea = nf(x); B, eb = nf(y); P_ = ch.mul(A, B)
            z = sum(x[i] * y[j] for i in range(k) for j in range(i)) % 2
            C, ec = nf(tuple((a + b) % 2 for a, b in zip(x, y)))
            # compare P_/sqrt2^(ea+eb) with (-1)^z C/sqrt2^ec: scale to equal powers
            s = (ea + eb - ec) // 2
            law &= np.array_equal(P_, (-1) ** z * C * (2 ** s))
    Jrank = f2rank([[int(i != j) for j in range(k)] for i in range(k)])
    rows.append((k, len(F), want, Jrank)); conc_ok &= len(F) == want and law and Jrank == (k if k % 2 == 0 else k - 1)
report("concurrency: k = 1..4 disjoint pairs give 2^k (k=1) or 2^(k+1) literal elements, the stated graded normal-form law, and commutator form J+I of rank k (even) or k-1 (odd)",
       conc_ok, str(rows))
X = np.array([[0, 1], [1, 0]], dtype=complex); Y = np.array([[0, -1j], [1j, 0]]); Z = np.diag([1, -1]).astype(complex); I2 = np.eye(2)
def kron(*ms):
    r = np.eye(1)
    for m_ in ms: r = np.kron(r, m_)
    return r
rep_ok = True
for k in range(1, 8):
    r = k // 2; gens = []
    for j in range(1, r + 1):
        gens.append(kron(*([Z] * (j - 1) + [X] + [I2] * (r - j)))); gens.append(kron(*([Z] * (j - 1) + [Y] + [I2] * (r - j))))
    if k % 2: gens.append(kron(*([Z] * r)) if r else np.eye(1))
    D = 2 ** r
    rel = all(np.allclose(gens[i] @ gens[j] + gens[j] @ gens[i], 2 * np.eye(D) * (i == j)) for i in range(k) for j in range(k))
    if k % 2 == 0:
        mons = [kron(np.eye(1)) if False else np.linalg.multi_dot([np.eye(D)] + [gens[i] for i in range(k) if S >> i & 1] + [np.eye(D)]) for S in range(2 ** k)]
        gram = np.array([[np.trace(a.conj().T @ b) for b in mons] for a in mons])
        rel &= np.allclose(gram, D * np.eye(2 ** k))           # 2^k trace-orthogonal monomials: the full matrix algebra on C^(2^r)
    rep_ok &= rel
report("representation: the displayed Z/X/Y tensor matrices realize k = 1..7 anticommuting involutions on dimension 2^floor(k/2); for even k the 2^k monomials are trace-orthogonal (full matrix algebra)",
       rep_ok)

# ---------- G. deterministic readout and the F09 defect ----------
U = gens_k2 = None
g2 = [kron(X), kron(Y)]                       # k = 2, r = 1: u_1 = X, u_2 = Y on C^2
Uop = g2[0] @ g2[1]; Vop = g2[1] @ g2[0]      # same signed action, V = -U
H = np.array([[1, 1], [1, -1]]); x0 = np.array([1, 0], dtype=complex)
def route(Ua, Va):
    Cm = np.block([[Ua, np.zeros((2, 2))], [np.zeros((2, 2)), Va]]); Hb = np.kron(H, np.eye(2)) / np.sqrt(2)
    v = Hb @ Cm @ Hb @ np.concatenate([x0, np.zeros(2)]); return np.linalg.norm(v[:2]), np.linalg.norm(v[2:])
plus, minus = route(Uop, Uop), route(Uop, Vop)
T = np.diag([1, -1]); Pp = np.full((2, 2), 0.5)
D09 = Pp @ T @ T @ Pp - (Pp @ T @ Pp) @ (Pp @ T @ Pp)
report("cover 5: two-sector routing: same word -> only sector 0 survives; V = -U -> only sector 1 survives (exact cancellation, no probability); F09 defect D = PT^2P - (PTP)^2 equals P for T = diag(1,-1), P the plus projector",
       np.allclose(plus, (1, 0)) and np.allclose(minus, (0, 1)) and np.allclose(Uop, -Vop) and np.allclose(D09, Pp) and np.allclose(Pp @ T @ Pp, 0))
jpath = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'cover_replay.json')
if '--write' in sys.argv: json.dump(out, open(jpath, 'w'), indent=1, sort_keys=True)
else: report("cover_replay.json is exactly the recomputed data", os.path.exists(jpath) and json.load(open(jpath)) == json.loads(json.dumps(out, sort_keys=True)))
print("PASS" if ok_all else "FAIL")

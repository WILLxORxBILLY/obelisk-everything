p = find_prime(1 << 20); wp = primitive_8th_root(p)
# ================= A. the Gaussian-integer lemma =================
def gpow(z, n):
    r = (1, 0)
    for _ in range(n): r = (r[0] * z[0] - r[1] * z[1], r[0] * z[1] + r[1] * z[0])
    return r
lemA = all(((gpow((a, b), 8)[1] == 0) == (a * b == 0 or abs(a) == abs(b))) for a in range(-60, 61) for b in range(-60, 61) if (a, b) != (0, 0))
report("A: for integer counts a, b (not both 0), u = (a + b i)/sqrt(a^2 + b^2) is a root of unity exactly when ab = 0 or |a| = |b|. Proof: u^2 = z/conj(z) lies in Q(i), whose roots of unity are +-1, +-i; so u is a root of unity iff z/conj(z) is one of them iff z is real, imaginary or on a diagonal. Equivalently z^8 is real; checked exactly for all |a|, |b| <= 60",
       lemA)
# ================= B. equal counts are the native real turns, and they stay finite =================
B_ok = True; sizes = []
for cname, Jr in (('H+H', [2, 1, 8, 4]), ('K4', [14, 13, 11, 7])):
    nn = 4; S = structures(Jr, nn); Bq = Bf(Jr)
    for c in (0, 3):
        qv = S[c]; g, m = real_generators(Jr, nn, qv); d = 2 ** m
        odd = [v for v in range(1, 16) if qv[v] == 1]
        turns = {v: (np.eye(d) + g[v]) / np.sqrt(2) for v in odd}
        # conjugation by (1 + g_a)/sqrt2 sends g_x to +-g_(T_a x), T_a x = x + B(a, x) a (the native turn)
        for a_ in odd:
            U = turns[a_]
            for x in range(1, 16):
                img = U @ g[x] @ U.conj().T; y = x ^ (a_ if Bq(a_, x) else 0)
                B_ok &= np.allclose(img, g[y]) or np.allclose(img, -g[y])
        # the group they generate is finite: breadth-first search on exact rounded matrices
        key = lambda M: tuple(np.round(M.real * 2 ** (m + 2)).astype(int).ravel().tolist()) + tuple(np.round(M.imag * 2 ** (m + 2)).astype(int).ravel().tolist())
        seen = {key(np.eye(d, dtype=complex)): np.eye(d, dtype=complex)}; todo = [np.eye(d, dtype=complex)]
        while todo and len(seen) < 100000:
            M = todo.pop()
            for U in turns.values():
                N = U @ M; kk = key(N)
                if kk not in seen: seen[kk] = N; todo.append(N)
        sizes.append((cname, c, len(seen))); B_ok &= len(seen) < 100000
report("B: equal counts are REALTURNS' real turns: for every odd actor g, conjugation by (1 + g)/sqrt2 sends each lift g_x to +-g_(T_g x), the native F18 turn (checked on two rank-4 charts and two structures each); the group the equal-count sums generate is finite (Clifford), so they alone stay classical",
       B_ok, ", ".join(f"{c0}/{c1}: {s} elements" for c0, c1, s in sizes))
# ================= C. one unequal sum on one odd word suffices =================
def odd_orbits(Jr, nn, qv):
    Bq = Bf(Jr); odd = [v for v in range(1, 1 << nn) if qv[v] == 1]; left = set(odd); orbs = []
    while left:
        start = min(left); seen = {start}; todo = [start]
        while todo:
            x = todo.pop()
            for a_ in odd:
                y = x ^ (a_ if Bq(a_, x) else 0)
                if y not in seen: seen.add(y); todo.append(y)
        orbs.append(sorted(seen)); left -= seen
    return orbs
orb_ok = True; txt1 = []
for cname, Jr in (('H+H', [2, 1, 8, 4]), ('K4', [14, 13, 11, 7]), ('J6', [36, 20, 11, 4, 2, 1]), ('J8', [22, 41, 73, 134, 97, 146, 148, 104])):
    nn = len(Jr); S = structures(Jr, nn); pattern = {}
    for c in range(1 << nn):
        sizes_ = tuple(sorted(len(o) for o in odd_orbits(Jr, nn, S[c]))); pattern.setdefault((arf(S[c], nn), sizes_), 0); pattern[(arf(S[c], nn), sizes_)] += 1
    if nn == 4: orb_ok &= set(pattern) == {(0, (3, 3)), (1, (10,))}
    else: orb_ok &= all(len(sz) == 1 for (_, sz) in pattern)
    txt1.append(f"{cname}: " + "; ".join(f"Arf {a0}, orbits {list(sz)} x{k}" for (a0, sz), k in sorted(pattern.items())))
report("C1: the native real turns (odd transvections T_g) act transitively on the odd grades for every signed structure of J6 and J8 (rank 6 and 8, both Arf invariants); at rank 4 they do so for Arf 1, and for Arf 0 the six odd grades split into two orbits of three (so(4) = su(2) + su(2) is not simple)",
       orb_ok, " | ".join(txt1))
C2 = True; txt = []
vec = lambda A: np.concatenate([A.real.ravel(), A.imag.ravel()])
for cname, Jr, cs in (('H+H', [2, 1, 8, 4], (0, 3)), ('K4', [14, 13, 11, 7], (0, 3)), ('J6', [36, 20, 11, 4, 2, 1], (0, 63))):
    nn = len(Jr); S = structures(Jr, nn)
    for c in cs:
        qv = S[c]; g, m = real_generators(Jr, nn, qv); d = 2 ** m
        odd = [v for v in range(1, 1 << nn) if qv[v] == 1]; turns = [(np.eye(d) + g[v]) / np.sqrt(2) for v in odd]
        reps_ = [o[0] for o in odd_orbits(Jr, nn, qv)]
        def orbit_span(ws):
            orbit = [g[w] for w in ws]; keys = {tuple(np.round(x, 6).ravel()) for x in orbit}; i_ = 0
            while i_ < len(orbit):
                for U in turns:
                    N = U @ orbit[i_] @ U.conj().T; kk = tuple(np.round(N, 6).ravel())
                    if kk not in keys: keys.add(kk); orbit.append(N)
                i_ += 1
            return np.linalg.matrix_rank(np.array([vec(x) for x in orbit]))
        want = d * (d - 1) // 2 if arf(qv, nn) == 0 else d * (d + 1) // 2
        one = orbit_span(reps_[:1]); allr = orbit_span(reps_)
        ok_here = allr == want and ((one == want) == (len(reps_) == 1))
        C2 &= ok_here; txt.append(f"{cname}/{c}: one word {one}, one per orbit {allr}, of {want}")
report("C2: direct check: the conjugates under the real turns of one odd word per orbit span the whole Lie algebra of Aut(Theta) on the register; one word suffices exactly when there is one orbit", C2, "; ".join(txt))
J8r = [22, 41, 73, 134, 97, 146, 148, 104]; B8 = Bf(J8r); T8 = [[B8(x, y) for y in range(256)] for x in range(256)]
def span_(vs):
    S_ = {0}
    for v in vs: S_ |= {t ^ v for t in S_}
    return S_
def nondeg(vs):
    S_ = span_(vs); return len(S_) == 2 ** len(vs) and not any(r and all(T8[r][t] == 0 for t in S_) for r in S_)
def common6(w, v):
    if T8[w][v]: base = [w, v]
    else:
        y = next(t for t in range(1, 256) if T8[w][t] and not T8[v][t]); y2 = next(t for t in range(1, 256) if T8[v][t] and not T8[w][t])
        if T8[y][y2]: y2 ^= w
        base = [w, y, v, y2]
    while len(base) < 6:
        perp = [t for t in range(1, 256) if all(T8[t][b] == 0 for b in base)]
        z = perp[0]; z2 = next(t for t in perp if T8[z][t]); base += [z, z2]
    return base if nondeg(base) else None
pairs_ok = all(common6(w, v) is not None for w in range(1, 256) for v in range(1, 256) if v != w)
report("C3: every two distinct nonzero grades of J8 lie in a common nondegenerate rank-6 subspace (all 64,770 ordered pairs, by the construction: if B(w, v) = 0, partners y, y' with B(w, y) = B(v, y') = 1, B(v, y) = B(w, y') = 0, B(y, y') = 0 after y' + w, then a hyperbolic pair in the orthogonal complement); the same construction works in any nondegenerate chart of rank >= 6. With C1 at rank 6, the real turns of that subspace carry w to v, so at every rank >= 6 one odd word reaches every odd word", pairs_ok)
report("C4: THEOREM (the count boundary). On a nondegenerate chart, let (a + b w)/sqrt(a^2 + b^2) act on the register, for integer counts a, b and an odd word w. If ab = 0 or |a| = |b| it has finite order; |a| = |b| is the native real turn (Clifford), and the real turns together stay finite and classical (A, B). If ab != 0 and |a| != |b|, it is exp(theta w) with theta/pi irrational, so its closure is the whole circle exp(t w) (A). At rank >= 6, one such sum on a single odd word, with the native real turns, generates a dense subgroup of exactly SO(2^m) (Arf 0) or USp(2^m) (Arf 1): the Lie algebra holds every odd word (C1, C3), and their span is Lie(Aut(Theta)) (C2, native_charts.py M14). At rank 4 the same holds for Arf 1, and for Arf 0 it needs one such sum in each of the two orbits. With an odd silent charge the group is U(2^m) on its sector",
       lemA and B_ok and orb_ok and C2 and pairs_ok)
print("PASS" if ok_all else "FAIL")

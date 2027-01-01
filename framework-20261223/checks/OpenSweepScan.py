#!/usr/bin/env python3
"""Step 268 (Maldacena session, Jan 1, 2027). The open lines of steps 228, 232 and 248, settled by computation.
A. Step 228: every alternating form on 2m answers is the polar form of B(x, R x), R a product of turns by fixed things; so every
   function of degree at most two is one comparing and one plain question. The construction is general (on paper, in CHAIN 268);
   here it is run and checked: all forms for 2, 4, 6 answers, random ones for 8, 10, 12.
B. Step 232: two contacts on any parents, all 16 sign choices, squares -1 and +1: when do the two lifts commute up to a number?
C. Step 248: the least word bill of each record, exactly, by a recursion over (meaning, sign, depth, parity), cross-checked
   against step 248's own word-by-word count.
Prints OK lines; exits 1 on any failure. Deterministic."""
import itertools, json, os, random, sys
fails = 0
def check(c, msg):
    global fails
    if not c: fails += 1; print("FAIL", msg)
rng = random.Random(268)
DUMP = {"A": [], "B": {}, "C": {}}   # written only when OPENSWEEP_DUMP names a file; the printed log does not change
# ---------------- shared: the form B on F2^(2m) (bits 2i, 2i+1 are the pair a_i, b_i) ----------------
def Bform(m):
    lo = int("01" * m, 2) if m else 0
    return lambda u, v: bin(u & (((v & lo) << 1) | ((v >> 1) & lo))).count("1") & 1
# ---------------- A. step 228: every polar form is met ----------------
def mat_vec(M, v):
    r, i = 0, 0
    while v:
        if v & 1: r ^= M[i]
        v >>= 1; i += 1
    return r
def mat_mul(A, C): return [mat_vec(A, c) for c in C]
def transpose(M, n): return [sum(((M[j] >> i) & 1) << j for j in range(n)) for i in range(n)]
def inverse(M, n):
    aug = [(r, 1 << i) for i, r in enumerate(transpose(M, n))]; used = set(); piv = []
    for col in range(n):
        p = next((k for k in range(n) if k not in used and (aug[k][0] >> col) & 1), None)
        if p is None: raise ValueError("singular")
        used.add(p); piv.append((p, col))
        for k in range(n):
            if k != p and (aug[k][0] >> col) & 1: aug[k] = (aug[k][0] ^ aug[p][0], aug[k][1] ^ aug[p][1])
    rows = [0] * n
    for p, col in piv: rows[col] = aug[p][1]
    return transpose(rows, n)
def comb(U, x):
    w = 0
    for j in range(len(U)):
        if (x >> j) & 1: w ^= U[j]
    return w
def nullspace(rows, n):
    piv = {}
    for r in rows:
        for col, pr in piv.items():
            if (r >> col) & 1: r ^= pr
        if r == 0: continue
        col = (r & -r).bit_length() - 1
        for c2 in list(piv):
            if (piv[c2] >> col) & 1: piv[c2] ^= r
        piv[col] = r
    out = []
    for f in (j for j in range(n) if j not in piv):
        x = 1 << f
        for col, r in piv.items():
            if (r >> f) & 1: x |= 1 << col
        out.append(x)
    return out
def solve_in(U, conds, B):
    """w in span(U) with B(c, w) = t for every (c, t), or None"""
    piv = {}
    for c, t in conds:
        r = sum(B(c, U[j]) << j for j in range(len(U)))
        for col, (pr, pt) in piv.items():
            if (r >> col) & 1: r ^= pr; t ^= pt
        if r == 0:
            if t: return None
            continue
        col = (r & -r).bit_length() - 1
        for c2 in list(piv):
            pr, pt = piv[c2]
            if (pr >> col) & 1: piv[c2] = (pr ^ r, pt ^ t)
        piv[col] = (r, t)
    return comb(U, sum(1 << col for col, (r, t) in piv.items() if t))
def krylov(S, v):
    seq, basis = [v], [v]
    while True:
        nv = mat_vec(S, seq[-1]); r = nv
        for b in sorted(basis, reverse=True): r = min(r, r ^ b)
        if r == 0: return seq
        seq.append(nv); basis.append(r)
def realize(m, A):
    """A: alternating form on F2^(2m) as row bitmasks. Returns fixed things v_1..v_k: turning x by them in order gives R with
    B(x, (R + R^-1) y) = A(x, y). Steps: S with B(x, S y) = A(x, y); split the space into two S-invariant halves that hold no
    comparison inside (Krylov spaces of a vector of largest order and of its dual); there S = diag(T, T^t); H symmetric with
    H T = T^t H (Taussky and Zassenhaus); R0 = [[I,0],[HT,I]] [[I,H^-1],[0,I]], each block a product of turns."""
    n = 2 * m; B = Bform(m)
    S = mat_mul([1 << (i ^ 1) for i in range(n)], transpose(A, n))
    U = [1 << i for i in range(n)]; avec, bvec = [], []
    while U:
        best = []
        for _ in range(80):
            v = 0
            while v == 0: v = comb(U, rng.getrandbits(len(U)))
            kv = krylov(S, v)
            if len(kv) > len(best): best = kv
        C = best; k = len(C)
        w = solve_in(U, [(C[i], int(i == k - 1)) for i in range(k)], B)
        Cp = [w]
        for _ in range(k - 1): Cp.append(mat_vec(S, Cp[-1]))
        d = [solve_in(Cp, [(C[j], int(j == i)) for j in range(k)], B) for i in range(k)]
        check(all(x is not None for x in d), "dual basis")
        avec += C; bvec += d
        W = C + d
        U = [comb(U, x) for x in nullspace([sum(B(wv, U[j]) << j for j in range(len(U))) for wv in W], len(U))]
    P = avec + bvec; S0 = mat_mul(inverse(P, n), mat_mul(S, P))
    check(all((S0[j] >> m) == 0 for j in range(m)) and all((S0[m + j] & ((1 << m) - 1)) == 0 for j in range(m)), "S splits")
    T = [S0[j] & ((1 << m) - 1) for j in range(m)]
    # symmetric H with H T = T^t H: solve the linear system, pick an invertible solution
    idx = {(i, j): len({}) for i in range(m) for j in range(i, m)}
    idx = {key: t for t, key in enumerate(sorted(idx))}
    hij = lambda i, j: idx[(min(i, j), max(i, j))]
    eqs = []
    for i in range(m):
        for j in range(m):
            e = 0
            for l in range(m):
                if (T[j] >> l) & 1: e ^= 1 << hij(i, l)
                if (T[i] >> l) & 1: e ^= 1 << hij(l, j)
            eqs.append(e)
    basis = nullspace(eqs, len(idx)); H = None
    for _ in range(4000):
        x = comb(basis, rng.getrandbits(len(basis))) if basis else 0
        Hc = [0] * m
        for (i, j), t in idx.items():
            if (x >> t) & 1: Hc[j] |= 1 << i; Hc[i] |= 1 << j
        try: inverse(Hc, m); H = Hc; break
        except ValueError: pass
    check(H is not None, "an invertible symmetric H with H T = T^t H")
    L, K = inverse(H, m), mat_mul(H, T)
    check(transpose(L, m) == L and transpose(K, m) == K, "L and K symmetric")
    def sym_turns(Sy, side):
        base = (lambda i: 1 << i) if side == "a" else (lambda i: 1 << (m + i))
        out, rem = [], list(Sy)
        for i in range(m):
            for j in range(i + 1, m):
                if (rem[j] >> i) & 1:
                    out += [base(i) ^ base(j), base(i), base(j)]; rem[j] ^= 1 << i; rem[i] ^= 1 << j
        return out + [base(i) for i in range(m) if (rem[i] >> i) & 1]
    return [mat_vec(P, v) for v in sym_turns(L, "a") + sym_turns(K, "b")]
def product(m, turns):
    B = Bform(m); R = [1 << i for i in range(2 * m)]
    for v in turns: R = [c ^ (v if B(v, c) else 0) for c in R]
    return R
def forms(n, count=None):
    pairs = [(i, j) for i in range(n) for j in range(i + 1, n)]
    for bits in (range(1 << len(pairs)) if count is None else (rng.getrandbits(len(pairs)) for _ in range(count))):
        A = [0] * n
        for k, (i, j) in enumerate(pairs):
            if (bits >> k) & 1: A[i] |= 1 << j; A[j] |= 1 << i
        yield A
summary = []
for m, count in ((1, None), (2, None), (3, None), (4, 60), (5, 30), (6, 12)):
    n = 2 * m; B = Bform(m); met = tot = 0; most = 0; funcs_ok = 0
    for A in forms(n, count):
        turns = realize(m, A); R = product(m, turns); tot += 1; most = max(most, len(turns))
        q = lambda x: B(x, mat_vec(R, x))
        met += all(q((1 << i) ^ (1 << j)) ^ q(1 << i) ^ q(1 << j) == (A[i] >> j) & 1 for i in range(n) for j in range(i + 1, n))
        if tot <= 8:   # a function of degree at most two with this polar form, read by the comparing and one plain question
            lin, c = rng.getrandbits(n), rng.getrandbits(1)
            f = lambda x: (sum(((A[i] >> j) & 1) & (x >> i) & (x >> j) & 1 for i in range(n) for j in range(i + 1, n)) + bin(x & lin).count("1") + c) & 1
            g = [f(x) ^ q(x) for x in range(1 << n)]
            lam = [g[1 << i] ^ g[0] for i in range(n)]
            v = sum(lam[i] << (i ^ 1) for i in range(n))      # B(v, e_i) = lam_i
            funcs_ok += all(f(x) == q(x) ^ B(v, x) ^ g[0] for x in range(1 << n))
    check(met == tot, f"polar forms met for {n} answers"); check(most <= 3 * m * m - m, f"turns within 3m^2 - m for {n} answers")
    check(funcs_ok == min(tot, 8), f"functions read for {n} answers")
    DUMP["A"].append([n, met, tot, most, count is None])
    summary.append(f"{n}: {met}/{tot}{' (all)' if count is None else ''}, at most {most} turns")
print("OK A: every alternating form is the polar form of B(x, R x), R made by turns of x by fixed things, so every function of"
      " degree at most two is one comparing and one plain question (checked for every x on the first 8 of each size). Forms met: "
      + "; ".join(summary) + ". The turns never pass 3m^2 - m")
# ---------------- B. step 232: contacts on any parents ----------------
def beta_fn(m, sqneg):
    def beta(u, v):
        s = 0
        for i in range(2 * m):
            if u >> i & 1:
                for j in range(2 * m):
                    if v >> j & 1 and ((sqneg and i == j) or (i % 2 == 1 and j == i - 1)): s ^= 1
        return s
    return beta
def mul(a, b, beta):
    o = {}
    for s, x in a.items():
        for t, y in b.items():
            o[s ^ t] = o.get(s ^ t, 0) + x * y * (-1 if beta(s, t) else 1)
    return {k: v for k, v in o.items() if v}
def relation(E, F, beta):
    ef, fe = mul(E, F, beta), mul(F, E, beta)
    if ef == fe and ef: return 1
    if ef and ef == {k: -v for k, v in fe.items()}: return -1
    return 0
def rank(vs):
    bs = []
    for v in vs:
        for x in bs: v = min(v, v ^ x)
        if v: bs.append(v)
    return len(bs)
def classify(m, pairs, sqneg):
    B, beta = Bform(m), beta_fn(m, sqneg); sq = lambda v: mul({v: 1}, {v: 1}, beta)[0]; tab = {}; law = same = flips = kk = 0
    for (p, q), (r, s) in pairs:
        kind = ("independent" if rank([p, q, r, s]) == 4 else "share a parent" if {p, q} & {r, s}
                else "make the same thing" if p ^ q == r ^ s else "other dependent")
        M = (B(p, r), B(p, s), B(q, r), B(q, s)); alike = len(set(M)) == 1
        if kind == "make the same thing":   # kappa: q s = kappa p r; kappa': q r = kappa' p s; kappa kappa' = - p^2 q^2
            k1 = mul({q: 1}, {s: 1}, beta)[q ^ s] * mul({p: 1}, {r: 1}, beta)[p ^ r]
            k2 = mul({q: 1}, {r: 1}, beta)[q ^ r] * mul({p: 1}, {s: 1}, beta)[p ^ s]
            kk += k1 * k2 == -sq(p) * sq(q)
        if sq(p) != sq(q) or sq(r) != sq(s): continue          # a lift that squares to 0 has no inverse
        rel = {sg: relation({p: sg[0], q: sg[1]}, {r: sg[2], s: sg[3]}, beta) for sg in itertools.product((1, -1), repeat=4)}
        has = all(rel.values()); tab[(kind, alike)] = tab.get((kind, alike), 0) + 1
        law += has == (alike or kind == "make the same thing") and (all(rel.values()) or not any(rel.values()))
        if alike: law += 0 if len(set(rel.values())) == 1 and rel[(1, 1, 1, 1)] == (-1) ** M[0] else -10**6
        if kind == "make the same thing":
            same += 1; flips += all((rel[sg] == rel[(1, 1, 1, 1)]) == (sg[0] * sg[1] * sg[2] * sg[3] == 1) for sg in rel)
    return tab, law, same, flips, kk
out = []
for sqneg in (True, False):
    contacts = [(p, q) for p in range(1, 16) for q in range(p + 1, 16) if Bform(2)(p, q)]
    pairs = [(c, d) for c, d in itertools.product(contacts, repeat=2) if c != d]
    tab, law, same, flips, kk = classify(2, pairs, sqneg)
    DUMP["B"]["squares " + ("-1" if sqneg else "+1")] = sorted([k, int(a), c] for (k, a), c in tab.items())
    n_inv = sum(tab.values())
    check(law == n_inv, f"the law on two pairs (squares {'-1' if sqneg else '+1'})"); check(flips == same, "flips with the signs")
    check(kk == sum(1 for (p, q), (r, s) in pairs if p ^ q == r ^ s and {p, q} != {r, s} and not ({p, q} & {r, s})), "kappa kappa' = -p^2 q^2")
    check(all(not al for (kind, al) in tab if kind != "independent"), "alike needs independent parents")
    contacts3 = [(p, q) for p in range(1, 64) for q in range(p + 1, 64) if Bform(3)(p, q)]
    sample = []
    while len(sample) < 1500:
        c, d = rng.choice(contacts3), rng.choice(contacts3)
        if c != d: sample.append((c, d))
    for (p, q) in rng.sample(contacts3, 300):   # and pairs that make the same thing, on purpose
        others = [(r, s) for (r, s) in contacts3 if r ^ s == p ^ q and (r, s) != (p, q)]
        if others: sample.append(((p, q), rng.choice(others)))
    tab3, law3, same3, flips3, _ = classify(3, sample, sqneg)
    check(law3 == sum(tab3.values()) and flips3 == same3, f"the law on three pairs, sampled (squares {'-1' if sqneg else '+1'})")
    out.append(f"squares {'-1' if sqneg else '+1'}: two pairs, all {len(pairs)} ordered pairs of contacts ({n_inv} with lifts that have an inverse;"
               f" {same} make the same thing); three pairs, {sum(tab3.values())} sampled ({same3} make the same thing)")
print("OK B: two contacts' lifts commute up to a number just when the four comparisons are alike (possible only on independent"
      " parents; the number is then fixed by the comparison, whatever the signs) or the two contacts make the same thing (the pattern"
      " is then mixed, yet a relation always holds, and which one flips with the product of the four signs). On parents that share"
      " one, or with three adding to nothing, never. " + "; ".join(out))
# ---------------- C. step 248: the least word bill, exactly ----------------
def beta248(m): return beta_fn(m, True)
def least(m, start, D):
    B, bt = Bform(m), beta248(m); st = {}
    for s in start: st.setdefault((s, 0, 0), {})[0] = 0
    for d in range(1, D + 1):
        new = {}; items = list(st.items())
        for (m1, s1, d1), P1 in items:
            for (m2, s2, d2), P2 in items:
                if max(d1, d2) != d - 1 or not B(m1, m2): continue
                key = (m1 ^ m2, s1 ^ s2 ^ bt(m1, m2), d); cur = new.setdefault(key, {})
                for a1 in P1.values():
                    for a2 in P2.values():
                        a = a1 + a2 + 1
                        if (a & 1) not in cur or a < cur[a & 1]: cur[a & 1] = a
        st.update(new)
    return st
def words(m, start, D):   # step 248's count, word by word
    B, bt = Bform(m), beta248(m); things = [(s, 0, 0, 0) for s in start]; n_last = len(things)
    for d in range(1, D + 1):
        lo = len(things) - n_last; new = []
        for i, a in enumerate(things):
            for j, b in enumerate(things):
                if (i >= lo or j >= lo) and B(a[0], b[0]): new.append((a[0] ^ b[0], a[1] ^ b[1] ^ bt(a[0], b[0]), a[2] + b[2] + 1, d))
        things += new; n_last = len(new)
    return things
st3, w3 = least(2, [1, 2, 4, 8, 5], 3), words(2, [1, 2, 4, 8, 5], 3)
mins = {}
for mean, sg, a, d in w3:
    mins.setdefault((mean, sg, d), {}); cur = mins[(mean, sg, d)]
    if (a & 1) not in cur or a < cur[a & 1]: cur[a & 1] = a
check(mins == st3, "the recursion agrees with the word-by-word count (two pairs and one link, depth 3: 3653 things)")
worlds = [("one pair", 1, [1, 2]), ("two pairs alone", 2, [1, 2, 4, 8]), ("two pairs and one link", 2, [1, 2, 4, 8, 5]),
          ("two pairs and all three links", 2, [1, 2, 4, 8, 5, 10, 15]), ("three pairs and two links", 3, [1, 2, 4, 8, 16, 32, 5, 20])]
lines = []; witness = None
for name, m, start in worlds:
    st = least(m, start, 11); rec = {}
    for (mean, sg, d), P in st.items():
        r = rec.setdefault((mean, sg), {"e": d, "par": set(), "L": 10**9})
        r["e"] = min(r["e"], d); r["par"] |= set(P); r["L"] = min(r["L"], min(P.values()))
    check(max(r["L"] for r in rec.values()) <= 11, "every least bill found within the depth searched")
    check(all(len(r["par"]) == 1 for r in rec.values()), f"{name}: one parity of acts per record")
    byE = {}
    for k, r in rec.items(): byE.setdefault(r["e"], set()).add(r["L"])
    cnt = {}
    for r in rec.values(): cnt[(r["e"], r["L"])] = cnt.get((r["e"], r["L"]), 0) + 1
    DUMP["C"][name] = sorted([e, L, c] for (e, L), c in cnt.items())
    lines.append(f"{name}: {len(rec)} records, least bill by round end " + ", ".join(f"{e}: {'/'.join(map(str, sorted(v)))}" for e, v in sorted(byE.items())))
    if name.startswith("three"):
        check(byE.get(3) == {3, 4, 5, 6, 7}, "round end 3 holds records with least bills 3 to 7")
        lo = min((k for k in rec if rec[k]["e"] == 3 and rec[k]["L"] == 3)); hi = min((k for k in rec if rec[k]["e"] == 3 and rec[k]["L"] == 7))
        witness = (lo, hi)
print("OK C: the least word bill of each record, exactly (checked against the word-by-word count). " + "; ".join(lines)
      + f". So it is not a reading of the round end: in the world of three pairs and two links, the records {witness[0]} and {witness[1]}"
      " (meaning, sign) both first come at round end 3, and their least bills are 3 and 7. Every record's words have one parity of acts")
_b = beta_fn(2, True); _ex = []
for sg in itertools.product((1, -1), repeat=4):
    _ex.append([list(sg), relation({1: sg[0], 2: sg[1]}, {5: sg[2], 6: sg[3]}, _b)])
DUMP["example"] = {"parents": [1, 2, 5, 6], "comparisons": [Bform(2)(1, 5), Bform(2)(1, 6), Bform(2)(2, 5), Bform(2)(2, 6)], "relations": _ex}
if os.environ.get("OPENSWEEP_DUMP"): json.dump(DUMP, open(os.environ["OPENSWEEP_DUMP"], "w"), sort_keys=True)
print("ALL OK" if fails == 0 else f"{fails} FAILURES"); sys.exit(1 if fails else 0)

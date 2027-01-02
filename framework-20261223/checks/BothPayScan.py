#!/usr/bin/env python3
"""Step 284 (Maldacena session, Jan 2, 2027). The bill's factor 1 where it is hardest: x used once on each side, and both sides pay.
A. The normal form (on paper, checked): a walk is a sum over its prefix products, P(x) = sum_k pi_k Delta_k, pi_k the product of its
   first k paid questions (each affine in x), Delta_k the change of what it is left with when it first fails at step k+1 instead of k.
   So the reading of two walks is B(P, Q) = sum_{k,l} pi_k rho_l B(Delta_k, E_l): a bilinear form in the two walks' prefix products.
B. No proof by a pure chain: a chain with one product per paid step, W_i = m_i (A_i + W_{i-1}) with m_i the paid questions (each walk
   inside out, merged in any order), A_i affine and the output an affine function plus any of the W_i, is a linear condition, decided
   exactly here by elimination. It fails for many comparings with 5 and 6 answers, where the published tables already give at most
   turns products. So if the factor 1 holds when both sides pay, its proof is not a pure chain.
C. Certificates with 7 answers: comparings where both sides pay, each with a stored circuit of at most turns products, found by the
   shaped search (each product's first input one paid step's own question) or the unconstrained one (both-pay/find_circuits.py, needs
   python-sat). Each is rebuilt from its two walks and the circuit is run on every pattern of answers. Those not settled are named.
Prints OK lines; exits 1 on any failure. Deterministic."""
import itertools, json, os, random, sys, collections
fails = 0
def check(c, msg):
    global fails
    if not c: fails += 1; print("FAIL", msg)
HERE = os.path.dirname(os.path.abspath(__file__))
def world(m):
    LO = int("01" * m, 2)
    B = lambda u, v: bin(u & (((v & LO) << 1) | ((v >> 1) & LO))).count("1") & 1
    T = lambda s, t: t ^ (s if B(s, t) else 0)
    return B, T
def walk(T, steps, x):
    node = x
    for kind, s in steps: node = T(s, node) if kind == "fix" else T(node, s)
    return node
# ---------------- A. the normal form ----------------
B4, T4 = world(4); rng = random.Random(284); okA = 0; nA = 0
def prefix_form(B, T, W, x):
    """(pi_0..pi_p, Delta_0..Delta_p): pi on the path where no earlier paid step failed; Delta from the fixed thing left by each failure"""
    paid = [i for i, (k, s) in enumerate(W) if k == "paid"]
    def on_path(i):
        node = x
        for kind, s in W[:i]: node = T(s, node) if kind == "fix" else node ^ s
        return node
    def left(i):              # fail at paid step i: the node becomes its fixed thing, the rest of the walk acts on fixed things
        node = W[i][1]
        for kind, s in W[i + 1:]: node = T(s, node) if kind == "fix" else T(node, s)
        return node
    q = [B(on_path(i), W[i][1]) for i in paid]
    pi = [1]
    for v in q: pi.append(pi[-1] & v)
    ends = [left(i) for i in paid] + [on_path(len(W))]          # what it is left with: fail at each paid step, or at none
    Delta = [ends[0]] + [ends[k] ^ ends[k + 1] for k in range(len(paid))]
    return pi, Delta
for _ in range(300):
    W1 = [(rng.choice(["fix", "paid"]), rng.randrange(1, 256)) for _ in range(rng.randint(1, 6))]
    W2 = [(rng.choice(["fix", "paid"]), rng.randrange(1, 256)) for _ in range(rng.randint(1, 6))]
    good = True
    for x in range(256):
        pi, D = prefix_form(B4, T4, W1, x); rho, E = prefix_form(B4, T4, W2, x)
        P = 0
        for k in range(len(pi)):
            if pi[k]: P ^= D[k]
        good &= P == walk(T4, W1, x)                              # the walk is the sum of its prefix products times Delta
        s = 0
        for k in range(len(pi)):
            for l in range(len(rho)): s ^= pi[k] & rho[l] & B4(D[k], E[l])
        good &= s == B4(walk(T4, W1, x), walk(T4, W2, x))
    okA += good; nA += 1
check(okA == nA, "the normal form")
print(f"OK A: on {nA} random pairs of walks (up to 6 steps each, paid or fixed, world of four pairs, every x), each walk is the sum of its"
      " prefix products times the changes of what it is left with, and the reading is sum_(k,l) pi_k rho_l B(Delta_k, E_l)")
# ---------------- B. pure chains ----------------
def reduce_add(piv, v):
    while v:
        h = v.bit_length() - 1
        if h in piv: v ^= piv[h]
        else: piv[h] = v; return
def in_span(piv, v):
    while v:
        h = v.bit_length() - 1
        if h in piv: v ^= piv[h]
        else: return False
    return True
def chain_exists(N, tt, mults):
    R = 1 << N; full = (1 << R) - 1; e = [full] + [sum(1 << r for r in range(R) if (r >> t) & 1) for t in range(N)]; k = len(mults); Pp = {}
    for j in range(k):
        acc = full
        for i in range(j, k): acc &= mults[i]; Pp[(j, i)] = acc
    for S in range(1 << k):
        piv = {}
        for t in e: reduce_add(piv, t)
        for j in range(k):
            Qj = 0
            for i in range(j, k):
                if (S >> i) & 1: Qj ^= Pp[(j, i)]
            if Qj:
                for t in e: reduce_add(piv, Qj & t)
        if in_span(piv, tt): return True
    return False
def merges(a, b):
    if not a: yield list(b); return
    if not b: yield list(a); return
    for r in merges(a[1:], b): yield [a[0]] + r
    for r in merges(a, b[1:]): yield [b[0]] + r
def reduced(B, T, m, P, Q, basis=False):
    """one x for each pattern of answers to the walks' fixed things (independent here); with basis=True the answers are to the
    reduced basis of them, in the order the search used (both-pay/find_circuits.py, basis_of)"""
    fx = [s for _, s in P + Q]; n = len(fx); D = 2 * m
    if basis:
        bs = []
        for v in fx:
            r = v
            for b in bs: r = min(r, r ^ b)
            if r: bs.append(r)
        fx = bs
    # one x for each pattern of answers: solve B(fx_i, x) = y_i
    rows = [(sum(B(f, 1 << c) << c for c in range(D)), i) for i, f in enumerate(fx)]
    piv = {}; comb = {}
    for vec, i in rows:
        tag = 1 << i
        for col, (pv, pt) in piv.items():
            if (vec >> col) & 1: vec ^= pv; tag ^= pt
        if vec == 0: return None
        col = (vec & -vec).bit_length() - 1
        for c2 in list(piv):
            pv, pt = piv[c2]
            if (pv >> col) & 1: piv[c2] = (pv ^ vec, pt ^ tag)
        piv[col] = (vec, tag)
    xs = []
    for y in range(1 << n):
        x = 0
        for col, (pv, pt) in piv.items():
            if bin(pt & y).count("1") & 1: x |= 1 << col
        xs.append(x)
    return n, xs
DUMP = {"B": [], "C": []}   # written only when BOTHPAY_DUMP names a file; the log does not change
rngB = random.Random(2840); lines = []; noch = {}
B6, T6 = world(6)
for p, q in ((2, 2), (3, 1), (3, 2), (4, 1), (3, 3), (4, 2), (5, 1)):
    c = collections.Counter(); got = 0
    while got < 20:
        P = [("paid", rngB.randrange(1, 1 << 12)) for _ in range(p)]; Q = [("paid", rngB.randrange(1, 1 << 12)) for _ in range(q)]
        red = reduced(B6, T6, 6, P, Q)
        if red is None: continue
        n, xs = red; got += 1
        tt = sum(B6(walk(T6, P, xs[y]), walk(T6, Q, xs[y])) << y for y in range(1 << n))
        def questions(W):
            res = []
            for i in range(len(W)):
                tab = 0
                for y in range(1 << n):
                    node = xs[y]
                    for kind, s in W[:i]: node = node ^ s
                    tab |= B6(node, W[i][1]) << y
                res.append(tab)
            return res
        a, b = questions(P), questions(Q)
        ok = any(chain_exists(n, tt, order) for order in merges(list(reversed(a)), list(reversed(b))))
        c["chain" if ok else "no chain"] += 1
    noch[(p, q)] = c["no chain"]; DUMP["B"].append([p, q, c["no chain"], 20]); lines.append(f"p = {p}, q = {q}: {c['no chain']} of 20 with no pure chain")
check(noch[(3, 2)] > 0 and noch[(3, 3)] > 0 and noch[(4, 2)] > 0, "both paying: some with no chain")
print("OK B: pure chains with one product per paid step (each walk inside out, merged in every order, every output set), decided exactly by"
      " elimination, in the world of six pairs: " + "; ".join(lines) + ". At 4, 5 and 6 answers the published tables give at most turns"
      " products anyway, so the factor 1 there is not always reached by a pure chain, more often when both sides pay: a proof has to be"
      " something else")
# ---------------- C. certificates with 7 answers ----------------
B7, T7 = world(7)
cert = json.load(open(os.path.join(HERE, "BothPayCircuits.json")))
def run(N, circ, out, r):
    g = []
    val = lambda L: (L[0] + sum((r >> j) & 1 for j in L[1]) + sum(g[k] for k in L[2])) & 1
    for A, Bq in circ: g.append(val(A) & val(Bq))
    return val(out)
hows = collections.Counter(); open_ = []; degs = collections.Counter()
for c in cert:
    P = [tuple(s) for s in c["P"]]; Q = [tuple(s) for s in c["Q"]]
    red = reduced(B7, T7, 7, P, Q, basis=True); check(red is not None, "the walks' fixed things are independent"); n, xs = red
    tt = sum(B7(walk(T7, P, xs[y]), walk(T7, Q, xs[y])) << y for y in range(1 << n))
    check(n == c["N"] and tt == c["tt"], "the reading as stored")
    turns = len(P) + len(Q); check(turns == c["turns"], "turns"); check(n <= turns, "answers <= turns")
    both = sum(1 for k, s in P if k == "paid") > 0 and sum(1 for k, s in Q if k == "paid") > 0
    check(both, "both sides pay")
    degs[c["degree"]] += 1
    DUMP["C"].append([c["p"], c["q"], c["degree"], c["how"].split()[0] if c["circuit"] is not None else "open"])
    if c["circuit"] is None: open_.append((c["seed"], c["n"], c["p"], c["q"], c["degree"])); continue
    check(len(c["circuit"]) <= turns, "products <= turns")
    check(all(k < i for i, (A, Bq) in enumerate(c["circuit"]) for k in A[2] + Bq[2]), "each product reads only earlier ones")
    check(all(run(n, c["circuit"], c["out"], r) == (tt >> r) & 1 for r in range(1 << n)), "the circuit is the reading")
    hows[c["how"].split()[0]] += 1
settled = len(cert) - len(open_)
print(f"OK C: {len(cert)} comparings with 7 answers where both sides pay (degrees: " + ", ".join(f"{d}: {k}" for d, k in sorted(degs.items()))
      + f"), each rebuilt from its two walks in the world of seven pairs: {settled} read with at most as many products as turns, each circuit"
      f" run on every pattern of answers ({hows['shaped']} found by the shaped search, {hows['unconstrained']} by the unconstrained one). Not settled"
      " (the searches did not finish): " + ("; ".join(f"seed {s}, #{n}: p = {p}, q = {q}, degree {d}" for s, n, p, q, d in open_) if open_ else "none"))
if os.environ.get("BOTHPAY_DUMP"): json.dump(DUMP, open(os.environ["BOTHPAY_DUMP"], "w"))
print("ALL OK" if fails == 0 else f"{fails} FAILURES"); sys.exit(1 if fails else 0)

#!/usr/bin/env python3
"""Step 296 (Maldacena session, Jan 2, 2027). Billy: "DO EVERYTHING DO BOTH". The bill's factor 1 where both sides pay (step 284),
continued on the 28 comparings that step 284 left open. Two new shapes of search. Half-linear: each product's first input is any
affine function of the answers alone (no earlier product in it); its second input is any affine function of the answers and earlier
products. Cut (after the Turok session's joint bill): f = f0 XOR l.D, where l is a sum of answers, D the change of f along a direction
a out of the hyperplane l = 0, and f0 the rest; f0 and D are read together with 6 products on the hyperplane, and l AND D is the 7th.
Full (step 296, second round): both inputs of each product are any affine functions of the answers and earlier products, and every
product is used by a later one or by the output. Every
circuit found is checked here by itself: the reading is rebuilt from the two walks (checks/BothPayCircuits.json, step 284) in the
world of seven pairs, and the circuit is run on every pattern of answers. Also checked: each product's first input uses no earlier
product. Prints OK lines; exits 1 on any failure. Deterministic."""
import collections, json, os, sys
fails = 0
def check(c, msg):
    global fails
    if not c: fails += 1; print("FAIL", msg)
HERE = os.path.dirname(os.path.abspath(__file__))
m = 7; D = 2 * m; LO = int("01" * m, 2)
def B(u, v): return bin(u & (((v & LO) << 1) | ((v >> 1) & LO))).count("1") & 1
def T(s, t): return t ^ (s if B(s, t) else 0)
def walk(steps, x):
    node = x
    for kind, s in steps: node = T(s, node) if kind == "fix" else T(node, s)
    return node
def xs_for(P, Q):
    """one x for each pattern of answers to the reduced basis of the walks' fixed things, in the order the searches used"""
    bs = []
    for v in [s for _, s in P + Q]:
        r = v
        for b in bs: r = min(r, r ^ b)
        if r: bs.append(r)
    n = len(bs); xs = {}
    for x in range(1 << D):
        y = sum(B(b, x) << i for i, b in enumerate(bs)); xs.setdefault(y, x)
        if len(xs) == 1 << n: break
    return n, [xs[y] for y in range(1 << n)]
def run(circ, out, r):
    g = []
    val = lambda L: (L[0] + sum((r >> j) & 1 for j in L[1]) + sum(g[k] for k in L[2])) & 1
    for A, Bq in circ: g.append(val(A) & val(Bq))
    return val(out)
old = json.load(open(os.path.join(HERE, "BothPayCircuits.json")))
new = json.load(open(os.path.join(HERE, "BothPayHalfCircuits.json")))
openi = [i for i, c in enumerate(old) if c["circuit"] is None]
check(len(openi) == 28 and sorted(r["index"] for r in new) == openi, "one record for each comparing step 284 left open")
found = []; still = []; byshape = collections.Counter()
for r in new:
    c = old[r["index"]]; check((r["seed"], r["n"]) == (c["seed"], c["n"]), "record matches")
    P = [tuple(s) for s in c["P"]]; Q = [tuple(s) for s in c["Q"]]
    n, xs = xs_for(P, Q); tt = sum(B(walk(P, xs[y]), walk(Q, xs[y])) << y for y in range(1 << n))
    check(n == c["N"] == 7 and tt == c["tt"], "the reading rebuilt from the walks")
    if r["circuit"] is None:
        still.append((c["seed"], c["n"], c["p"], c["q"], c["fP"], c["degree"], r["result"])); continue
    check(len(r["circuit"]) <= c["turns"], "products <= turns")
    check(all(k < i for i, (A, Bq) in enumerate(r["circuit"]) for k in A[2] + Bq[2]), "each product reads only earlier ones")
    check(r["how"] in ("half-linear", "cut", "full"), "how it was found")
    if r["how"] == "half-linear": check(all(A[2] == [] for A, Bq in r["circuit"]), "first inputs use no product")
    elif r["how"] == "cut":   # a cut f = f0 XOR l.D: the last product is l AND D, l a sum of answers alone, and the output adds it once
        l, a = r["cut"]; A, Bq = r["circuit"][-1]
        check(A[0] == 0 and A[1] == [b for b in range(7) if (l >> b) & 1] and A[2] == [] and (len(r["circuit"]) - 1) in r["out"][2], "the cut's last product")
        check(bin(l & a).count("1") & 1 == 1, "the cut's direction leaves the hyperplane")
    check(all(run(r["circuit"], r["out"], y) == (tt >> y) & 1 for y in range(1 << n)), "the circuit is the reading")
    found.append((c["p"], c["q"], c["fP"], c["degree"], r["how"])); byshape[(c["p"], c["q"], c["fP"])] += 1
hl = sum(1 for f in found if f[4] == "half-linear"); cu = sum(1 for f in found if f[4] == "cut"); fu = sum(1 for f in found if f[4] == "full")
print(f"OK A: of the {len(openi)} comparings with 7 answers where both sides pay that step 284 left open, {len(found)} are now read with at most"
      f" as many products as turns (7): {hl} by the half-linear search, {cu} by the cut search (f = f0 XOR l.D, f0 and D read together on the"
      f" hyperplane with 6 products, then one more), {fu} by the full search (both inputs free, every product used). Each reading is rebuilt from its two walks and each circuit run on all 128 patterns of answers."
      " By (paid on one side, paid on the other, fixed turns): " + ", ".join(f"{k}: {v}" for k, v in sorted(byshape.items())))
print(f"OK B: with step 284's 34, {34 + len(found)} of the 62 random comparings are read with at most turns products. Still open ({len(still)}): "
      + ("; ".join(f"seed {s}, #{n}: p = {p}, q = {q}, fixed {f}, degree {d} ({res})" for s, n, p, q, f, d, res in still) if still else "none"))
print("ALL OK" if fails == 0 else f"{fails} FAILURES"); sys.exit(1 if fails else 0)

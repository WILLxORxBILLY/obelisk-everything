#!/usr/bin/env python3
"""Write checks/obl/93m_half_linear.obl: one comparing settled in step 296, over its 128 patterns of answers."""
import json, sys
I = int(sys.argv[1]); base = "<repo>/framework-20261223/checks/"
old = json.load(open(base + "BothPayCircuits.json")); new = {r["index"]: r for r in json.load(open(base + "BothPayHalfCircuits.json"))}
c = old[I]; r = new[I]; circ, out = r["circuit"], r["out"]; N = c["N"]; R = 1 << N; tt = c["tt"]
cases = ["y" + format(y, "07b")[::-1] for y in range(R)]
X = [[(y >> j) & 1 for y in range(R)] for j in range(N)]
A, Bv, G = [], [], []
for y in range(R):
    g = []
    val = lambda L: (L[0] + sum((y >> j) & 1 for j in L[1]) + sum(g[k] for k in L[2])) & 1
    a_, b_ = [], []
    for Aa, Bb in circ:
        a, b = val(Aa), val(Bb); a_.append(a); b_.append(b); g.append(a & b)
    A.append(a_); Bv.append(b_); G.append(g); assert val(out) == (tt >> y) & 1
k = len(circ)
def expr(L, gates=True):
    terms = [f"x{j}" for j in L[1]] + ([f"g{kk + 1}" for kk in L[2]] if gates else []) + (["unit"] if L[0] else [])
    if not terms: return None
    e = terms[0]
    for t in terms[1:]: e = f"other({e}, {t})"
    return e
L = ['# Step 296. Billy, Jan 2: "DO EVERYTHING DO BOTH". The bill where both sides pay: one comparing step 284 left open, now read with',
     f'#   {k} products (as many as turns) by the half-linear search. Seed {c["seed"]}, #{c["n"]}: paid {c["p"]} and {c["q"]}, fixed {c["fP"]}, degree {c["degree"]}.',
     '# Cases: the 128 patterns of the 7 answers (x0 to x6, in the order of the search). For each product i: ai its first input (the answers',
     '#   alone), bi its second (the answers and earlier products), gi the product. reading: the comparing of the two walks (rebuilt from',
     '#   them in checks/BothPayHalfScan.py). other() adds (xor).',
     '# With one read, the number in a judgment is its value; with a list, the group of cases that read alike, numbered as they first come up.',
     'model HalfLinear {', '  case [' + ", ".join(cases) + ']', '}', f'read unit = {[1] * R}']
L += [f'read x{j} = {X[j]}' for j in range(N)]
for i in range(k): L += [f'read a{i + 1} = {[A[y][i] for y in range(R)]}', f'read b{i + 1} = {[Bv[y][i] for y in range(R)]}', f'read g{i + 1} = {[G[y][i] for y in range(R)]}']
L += [f'read reading = {[(tt >> y) & 1 for y in range(R)]}']
L += ['# each first input is a sum of answers alone']
for i, (Aa, Bb) in enumerate(circ):
    e = expr(Aa, gates=False); L.append(f'prove force(unit, 1, other(a{i + 1}, {e}), 0)' if e else f'prove force(unit, 1, a{i + 1}, 0)')
L += ['# each second input is a sum of answers and earlier products']
for i, (Aa, Bb) in enumerate(circ):
    e = expr(Bb); L.append(f'prove force(unit, 1, other(b{i + 1}, {e}), 0)' if e else f'prove force(unit, 1, b{i + 1}, 0)')
L += ['# each product is 1 exactly when both its inputs are 1']
for i in range(k):
    seen = []
    for y in range(R):
        pr = (A[y][i], Bv[y][i])
        if pr not in seen: seen.append(pr)
    L += [f'prove force([a{i + 1}, b{i + 1}], {kk}, g{i + 1}, {int(pr == (1, 1))})' for kk, pr in enumerate(seen)]
L += ['# the reading is the output sum', f'prove force(unit, 1, other(reading, {expr(out)}), 0)',
      '# the answers alone do not give it: the products are needed', f'prove force(unit, 1, other(reading, {expr([0, out[1], []], gates=False) or "unit"}), "free")']
open(base + "obl/93m_half_linear.obl", "w").write("\n".join(L) + "\n"); print(len([l for l in L if l.startswith("prove")]), "judgments")

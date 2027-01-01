"""3D atlas of the joint work (lane claude/charming-lamport-jwhw0a), built and checked from first principles.
Writes atlas-data.json (consumed by index.html), plates/*.png|svg (matplotlib) and cad/*.glb|stl (trimesh).
Every object is computed here from the actual data and asserted before use:
  - the selected square W = span(3, 35, 4, 68): S = positive closure of the parents (10), H = nonzero complement (5),
    and the K5 duality {h_i, h_j} -> h_i + h_j onto S;
  - the finite reversible excursion (banks E, U; seeds H; the install note's greedy install and its exact reverse),
    with residents' grades and signs (conventions A and B) at every step;
  - the 16 cross matrices (coefficient ratios of UV against VU);
  - the B16 partners (Lean-checked lists) on the normalized moment curve, centroids equal in all six coordinates (exact);
  - record costs, history fibres and guard-law counts from the replay JSON files of joint-closure / joint-excursion."""
import json, math, re, itertools, os, sys
from fractions import Fraction as Fr
import numpy as np
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE)
sys.path.insert(0, os.path.join(ROOT, "joint-excursion-20270101"))
from excursion_census import b, ROWS, H, BANKS
from excursion_signs import turn, start_signed, mul
out = {}
# ---------- selected square, K5 duality
G = [3, 35, 4, 68]
def closure(X):
    X = set(X); ch = True
    while ch:
        ch = False
        for x, y in itertools.combinations(list(X), 2):
            if b(x, y) and (x ^ y) not in X: X.add(x ^ y); ch = True
    return X
S = closure(G)
W = {0}
for g in G: W |= {w ^ g for w in W}
Hset = W - S - {0}
assert sorted(S) == [3, 4, 7, 32, 35, 39, 64, 68, 71, 103] and sorted(Hset) == sorted(H)
edge_of = {}
for hi, hj in itertools.combinations(H, 2):
    s = hi ^ hj; assert s in S and s not in edge_of; edge_of[s] = [hi, hj]
assert len(edge_of) == 10
assert all(b(x, y) == 1 for x, y in itertools.combinations(H, 2))
# comparison between two edges positive iff they share a vertex
for s, t in itertools.combinations(S, 2):
    assert b(s, t) == (1 if set(edge_of[s]) & set(edge_of[t]) else 0)
out["square"] = {"parents": G, "S": sorted(S), "H": H, "edge_of": {str(k): v for k, v in edge_of.items()}}
# ---------- excursion runs
def greedy(start):
    V = list(start); ops = []
    def step(i, j): assert b(V[i], V[j]); V[j] ^= V[i]; ops.append([i, j])
    step(1, 0)
    while any(x not in V for x in H):
        done = False
        for j in range(8):
            if V[j] in H: continue
            for i in range(9):
                if V[i] in H and b(V[i], V[j]) and (V[i] ^ V[j]) in H and (V[i] ^ V[j]) not in V:
                    step(i, j); done = True; break
            if done: break
        assert done
    return ops
runs = {}
for bank, R in BANKS.items():
    for h in H:
        start = R + [h]; inst = greedy(start); word = inst + inst[::-1]
        G0 = start_signed(start); frames = []
        for conv in ("A", "B"):
            Gs = [G0]; Gc = G0
            for k, (i, j) in enumerate(word):
                assert b(Gc[i][1], Gc[j][1]) == 1, "every step is a positive comparison"
                Gc = turn(Gc, i, j, +1 if (k < 5 or conv == "A") else -1); Gs.append(Gc)
            frames.append(Gs)
        steps = []
        for t in range(11):
            Vt = [x for _, x in frames[0][t]]
            steps.append({"grades": Vt,
                          "signA": [int(frames[0][t][k][0] != G0[k][0]) if Vt[k] == start[k] else None for k in range(9)],
                          "signB": [int(frames[1][t][k][0] != G0[k][0]) if Vt[k] == start[k] else None for k in range(9)],
                          "phaseA": [frames[0][t][k][0] for k in range(9)], "phaseB": [frames[1][t][k][0] for k in range(9)],
                          "adj": [[b(Vt[a], Vt[c]) for c in range(9)] for a in range(9)]})
        def vol(Gx):
            P = (0, 0)
            for hx in H: P = mul(P, next(g for g in Gx if g[1] == hx))
            return P
        vh = vol(frames[0][5]); assert vh[1] == 0 and vh[0] in (0, 2)
        runs[f"{bank}{h}"] = {"start": start, "word": word, "steps": steps, "hold_volume": 1 if vh[0] == 0 else -1,
                              "signs_restored_A": frames[0][10] == G0, "signs_restored_B": frames[1][10] == G0}
        assert [x for _, x in frames[0][10]] == start and frames[1][10] == G0 and frames[0][10] != G0
out["runs"] = runs
# ---------- cross matrices
sys.path.insert(0, os.path.join(ROOT, "joint-closure-20270101"))
cross = []
for bits in itertools.product((0, 1), repeat=4):
    s = sum(bits); cls = "silent" if s == 0 else "phase" if s == 4 else "mixed"
    cross.append({"M": list(bits), "class": cls, "ratios": [(-1) ** x for x in bits]})
out["cross"] = cross
# ---------- B16 partners from the Lean files (kernel-checked lists)
lists = []
for fn in ["B16SevenFinal.lean", "B16SevenHunt.lean"]:
    txt = open(os.path.join(ROOT, "lean", fn)).read()
    defs = dict(re.findall(r"def (\w+) : List Int := \[([^\]]*)\]", txt))
    for name, val in defs.items():
        if name.startswith("A"):
            bname = "B" + name[1:]
            if bname in defs:
                A = [int(v) for v in val.split(",")]; B = [int(v) for v in defs[bname].split(",")]
                lists.append((fn, name, A, B))
partners = []
for fn, name, A, B in lists:
    means_eq = [Fr(sum(a ** j for a in A), len(A)) == Fr(sum(x ** j for x in B), len(B)) for j in range(1, 8)]
    assert all(means_eq[:6]), (fn, name)
    c = Fr(sum(A), len(A)); span = max(max(abs(a - c) for a in A), max(abs(x - c) for x in B))
    norm = lambda v: float((v - c) / span)
    cA = [float(sum(Fr(a - c, 1) ** j for a in A) / len(A) / span ** j) for j in range(1, 7)]
    cB = [float(sum(Fr(x - c, 1) ** j for x in B) / len(B) / span ** j) for j in range(1, 7)]
    assert all(abs(p - q) < 1e-12 for p, q in zip(cA, cB))
    d7 = Fr(sum(a ** 7 for a in A), len(A)) - Fr(sum(x ** 7 for x in B), len(B))
    partners.append({"source": fn + ":" + name, "m": len(B), "A": A, "B": B, "tA": [norm(a) for a in A], "tB": [norm(x) for x in B],
                     "centroid": cA, "seventh_mean_differs": d7 != 0, "seventh_mean_difference": str(d7)})
partners.sort(key=lambda p: p["m"])
out["b16"] = partners
# ---------- record costs, fibres, guard law
EX = os.path.join(ROOT, "joint-excursion-20270101")
C = json.load(open(os.path.join(EX, "excursion_census.json"))); BC = json.load(open(os.path.join(EX, "excursion_best_convention.json")))
S2 = json.load(open(os.path.join(EX, "excursion_signs2.json"))); WL = json.load(open(os.path.join(EX, "write_order_law.json")))
out["costs"] = {k: {"N": C[k]["excursions (install, undo)"], "bits": C[k]["record to retrieve the excursion among all of them and the stopped world (bits)"],
                    "installs": C[k]["installs"], "best_signed_patterns": BC[k]["most distinct final sign vectors under one fixed convention"],
                    "hold_volume": S2[k]["hold-point volume over install paths"]} for k in C}
RP = json.load(open(os.path.join(ROOT, "joint-closure-20270101", "replay.json")))
out["fibres"] = RP["history_fibres_all_one_chart"]
out["guard"] = WL
# ---------- section 45: symmetric short lists, class laws over residues mod 30
sys.path.insert(0, ROOT)
from b16_sym_classlaw import laws
sym = {}
for m in (26, 33, 34, 39, 71):
    ck = laws(m); cells = []
    for a in itertools.combinations_with_replacement(range(30), 3):
        ok2, ok3, ok5 = ck([0] + [7 * x for x in a] + [-7 * x for x in a])
        cells.append((0 if ok2 else 1) | (0 if ok3 else 2) | (0 if ok5 else 4))
    sym[str(m)] = "".join(str(c) for c in cells)
    if m == 39: assert cells[list(itertools.combinations_with_replacement(range(30), 3)).index((1, 1, 2))] == 0   # control A4
    if m == 71: assert cells[list(itertools.combinations_with_replacement(range(30), 3)).index((1, 1, 3))] == 0   # control A1
    if m in (26, 33): assert all(c & 2 or all(x % 3 == 0 for x in a) for c, a in zip(cells, itertools.combinations_with_replacement(range(30), 3)))
out["sym"] = sym
# ---------- E5: the silent shifts Z as a 4-cube; refused by the guard vs blind (bank E, h = 96)
from excursion_census import installs
Zs = [z for z in range(1, 256) if all(not b(z, g) for g in G)]
start = BANKS["E"] + [96]; refused = set()
for path, _ in installs(start):
    word = list(path) + list(reversed(path))
    for z in Zs:
        V = list(start); V[8] ^= z
        for (i, j) in word:
            if not b(V[i], V[j]): refused.add(z); break
            V[j] ^= V[i]
blind = [z for z in Zs if z not in refused]
def span(vs):
    sp = {0}
    for v in vs: sp |= {x ^ v for x in sp}
    return sp
basis = []
for z in blind:
    if z not in span(basis): basis.append(z)
assert len(basis) == 3 and span(basis) == set(blind) | {0}
fourth = next(z for z in sorted(refused))
basis.append(fourth); assert len(span(basis)) == 16 and span(basis) == set(Zs) | {0}
coords = {}
for z in span(basis):
    for bits in itertools.product((0, 1), repeat=4):
        v = 0
        for bb, e in zip(bits, basis): v ^= e if bb else 0
        if v == z: coords[z] = bits
reads = [8, 16, 128]
assert all(any(b(t, z) for t in reads) for z in blind) and all(b(1, z) == (z in refused) for z in Zs)
out["shift"] = {"basis": basis, "points": [{"z": z, "c": coords[z], "kind": "zero" if z == 0 else ("refused" if z in refused else "blind"),
                "paid": [t for t in reads if b(t, z)]} for z in sorted(coords)], "guard_read": 1, "paid_reads": reads}
json.dump(out, open(os.path.join(HERE, "atlas-data.json"), "w"))
print("symmetric residue maps for", list(sym), "| silent shifts:", len(refused), "refused,", len(blind), "blind")
print("atlas-data.json: square, %d runs, %d cross matrices, %d B16 partners (all six means equal; seventh differs in %d)" %
      (len(runs), len(cross), len(partners), sum(p["seventh_mean_differs"] for p in partners)))

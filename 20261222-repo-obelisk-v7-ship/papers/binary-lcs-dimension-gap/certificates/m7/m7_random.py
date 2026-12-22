"""Hostile random test of the m = 7 theorem on unmerged systems (not needed by
the proof).

Random systems S with exactly seven equations and incidence rank 6 (so the
seven equations form the shortest odd dependency), with parallel columns,
weight-four columns (active-able or not) and weight-six columns, odd signs.
For each S:
  exact   = least Pauli dimension of S itself (unmerged columns), computed by
            exhausting all admissible exchange forms (skipped if the form space
            has dimension > 18);
  merged  = the same for the merged system (one column per distinct support);
  pred    = the value given by the proof: 4 if the edge graph G contains a
            subdivision of K33; 8 if G is nonplanar without one; for planar G
            the minimum of L(g,s) over non-excluded nonempty sets s of
            triangles of G whose weight-four column is present (case table of
            m7_cases.py after relabelling G to its class representative);
            infinite if there is none (then S has no operator solution).
Requires exact == merged == pred and pred <= 128.
Run:  python3 -B m7_random.py [seed] [count] > m7_random.out
"""
import json
import random
import sys
from itertools import combinations
from collections import Counter
from m7lib import (VERTS, EDGES, ebit, edges_of, triangles_of, tri_mask,
                   popcount, rank, perm_tables, apply, PERMS, min_rank_odd)

seed = int(sys.argv[1]) if len(sys.argv) > 1 else 2026
count = int(sys.argv[2]) if len(sys.argv) > 2 else 600
rng = random.Random(seed)
INF = float("inf")

TR = json.load(open("triangulations.json"))
M = 1 << 21
planar = bytearray(M)
for g in TR:
    planar[int(g)] = 1
for g in range(M - 1, -1, -1):
    if planar[g]:
        x = g
        while x:
            low = x & -x
            planar[g ^ low] = 1
            x ^= low
# K33 subdivisions (rebuilt here)
K33 = set()
for six in combinations(VERTS, 6):
    z = next(v for v in VERTS if v not in six)
    for A in combinations(six, 3):
        B = [v for v in six if v not in A]
        g = sum(ebit(a, b) for a in A for b in B)
        K33.add(g)
        for a in A:
            for b in B:
                K33.add((g ^ ebit(a, b)) | ebit(a, z) | ebit(z, b))
table = {rec["g"]: rec for rec in json.load(open("cases7.json"))}
reps = list(table)
tabs = perm_tables()


def predict(G, quads):
    if not planar[G]:
        if any(G & k == k for k in K33):
            return 4
        return 8
    for p, tb in zip(PERMS, tabs):
        h = apply(tb, G)
        if h in table:
            break
    rec = table[h]
    tris = [tuple(t) for t in rec["tris"]]
    st = {int(k): v for k, v in rec["status"].items()}
    Qm = 0
    for t in triangles_of(G):
        if frozenset(set(VERTS) - set(t)) in quads:
            Qm |= 1 << tris.index(tuple(sorted(p[x] for x in t)))
    best = INF
    s = Qm
    while s:
        if st[s][0] not in ("E", "F"):
            best = min(best, st[s][1])
        s = (s - 1) & Qm
    return best


ALIVE = [(rec["g"], [tuple(t) for t in rec["tris"]], int(k), v[1])
         for rec in table.values() for k, v in rec["status"].items()
         if int(k) and v[0] not in ("E", "F")]
BIG = [a for a in ALIVE if a[3] > 8]


def random_system():
    mode = rng.random()
    if mode < 0.75:
        g0, tris, s0, L = rng.choice(BIG if rng.random() < 0.25 else ALIVE)
        p = rng.choice(PERMS)
        G = sum(ebit(p[a], p[b]) for (a, b) in edges_of(g0))
        act = [tuple(sorted(p[x] for x in tris[i])) for i in range(len(tris)) if s0 >> i & 1]
    else:
        G = sum(1 << k for k in range(21) if rng.random() < rng.choice((0.35, 0.5, 0.65)))
        act = []
    cols = []
    for e in edges_of(G):
        cols.append(frozenset(e))
        if rng.random() < 0.08:
            cols.append(frozenset(e))
    for t in triangles_of(G):
        if t in act or rng.random() < 0.3:
            cols.append(frozenset(set(VERTS) - set(t)))
            if rng.random() < 0.1:
                cols.append(frozenset(set(VERTS) - set(t)))
    for _ in range(rng.choice((0, 0, 1, 2))):
        cols.append(frozenset(rng.sample(VERTS, 4)))
    if rng.random() < 0.3:
        cols.append(frozenset(rng.sample(VERTS, 6)))
    # complete to rank 6 with random weight-four columns
    for _ in range(40):
        r = rank([sum(1 << j for j in range(len(cols)) if v in cols[j]) for v in VERTS])
        if r == 6:
            break
        cols.append(frozenset(rng.sample(VERTS, rng.choice((4, 4, 6)))))
    r = rank([sum(1 << j for j in range(len(cols)) if v in cols[j]) for v in VERTS])
    if r != 6:
        return None
    rng.shuffle(cols)
    return cols


stats = Counter()
bad = []
tried = 0
while stats["tested"] < count and tried < 50 * count:
    tried += 1
    cols = random_system()
    if cols is None:
        continue
    G = 0
    for c in cols:
        if len(c) == 2:
            G |= ebit(*sorted(c))
    quads = {c for c in cols if len(c) == 4}
    pred = predict(G, quads)
    merged = sorted(set(cols), key=lambda c: sorted(c))
    rm, _ = min_rank_odd(merged, limit_dim=18)
    if rm == "big":
        stats["skipped (merged form space > 2^18)"] += 1
        continue
    ru, _ = min_rank_odd(cols, limit_dim=18)
    if ru == "big":
        stats["unmerged skipped, merged compared"] += 1
        ru = rm
    Pm = INF if rm is None else 2 ** (rm // 2)
    Pu = INF if ru is None else 2 ** (ru // 2)
    stats["tested"] += 1
    stats[("pred", pred)] += 1
    if not (Pu == Pm == pred) or (pred != INF and pred > 128):
        bad.append((sorted(map(sorted, cols)), pred, Pm, Pu))
print("seed", seed, "systems generated", tried)
print(sorted(stats.items(), key=str))
print("mismatches:", len(bad))
for b in bad[:10]:
    print(b)
assert not bad
print("PASS m7_random")

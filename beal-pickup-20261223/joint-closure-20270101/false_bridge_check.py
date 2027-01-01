"""Independent exact check (own code) of the peer findings of 1 January 2027, in their stated abstract model:
SELECTED-SQUARE-DUALITY-20270101.md and FALSE-GEOMETRIC-BRIDGE-20270101.md (Drive folder obelisk; their
sources pin 4a19003d2 and 2bc940763).  W = F2^4 with the all-hit pairing B(x,y) = sum_{i != j} x_i y_j
(parents g1..g4), Z = F2^4 with the same nondegenerate form, V = W + Z orthogonal (rank 8).
Positive closure: add x + y whenever B(x, y) = 1.  Checks: S (closure of the parents) has 10 elements and its
nonzero complement H in W has 5; the single-seed table (5/75/150/15 seeds, closure sizes 15/15/20/11, true axes
attained 5/0/0/0, hits on S 4/4/6/0); the two-seed count (750 of 28,680 pairs of outside-W seeds attain H);
and the substitution map s -> s, h -> h + z preserves every comparison and every positive output on S u H,
for each of the 15 nonzero z (the table-level replacement witness)."""
import itertools, json
def BW(x, y):
    s = 0
    for i in range(4):
        for j in range(4):
            if i != j and (x >> i & 1) and (y >> j & 1): s ^= 1
    return s
def B(u, v):                      # u = w | z << 4
    return BW(u & 15, v & 15) ^ BW(u >> 4, v >> 4)
def closure(X):
    X = set(X); changed = True
    while changed:
        changed = False
        for x, y in itertools.combinations(list(X), 2):
            if B(x, y) and (x ^ y) not in X: X.add(x ^ y); changed = True
    return X
par = [1, 2, 4, 8]
S = closure(par); H = set(range(1, 16)) - S
out = {"S_size": len(S), "H_size": len(H), "H_pairwise_positive": all(B(a, b) for a, b in itertools.combinations(H, 2)),
       "H_sum_zero": (lambda t: t == 0)(__import__('functools').reduce(lambda a, b: a ^ b, H)),
       "no_internal_production_reaches_H": not (closure(S) & H)}
table = {}
outsiders = [v for v in range(1, 256) if v not in S]
for v in outsiders:
    w, z = v & 15, v >> 4
    kind = "true axis" if (w in H and z == 0) else "shifted axis" if (w in H) else "shifted edge" if (w in S and z) else "silent" if (w == 0) else "?"
    C = closure(S | {v})
    rec = table.setdefault(kind, {"count": 0, "closure sizes": set(), "true H attained": set(), "hits on S": set()})
    rec["count"] += 1; rec["closure sizes"].add(len(C)); rec["true H attained"].add(len(C & H)); rec["hits on S"].add(sum(B(v, s) for s in S))
out["single_seed"] = {k: {kk: (sorted(vv) if isinstance(vv, set) else vv) for kk, vv in r.items()} for k, r in table.items()}
outside_W = [v for v in outsiders if v >> 4]
succ = sum(1 for a, b in itertools.combinations(outside_W, 2) if H <= closure(S | {a, b}))
out["two_seed"] = {"pairs": len(outside_W) * (len(outside_W) - 1) // 2, "attain_H": succ}
# substitution map phi_z: S u H -> S u (H + z)
ok = True
for z in range(1, 16):
    phi = {s: s for s in S}; phi.update({h: h ^ (z << 4) for h in H})
    dom = list(S | H)
    for a, b in itertools.product(dom, repeat=2):
        if B(a, b) != B(phi[a], phi[b]): ok = False
        if a != b and B(a, b):
            p = a ^ b
            if p in phi and phi[p] != (phi[a] ^ phi[b]): ok = False
out["substitution_map_preserves_comparisons_and_outputs_all_15_shifts"] = ok
# r - 4 = 4 trusted linear reads on Z: every 3 functionals leave a nonzero shift unseen; some 4 see every shift
def dot(t, z): return bin(t & z).count("1") & 1
three_fail = all(any(all(dot(t, z) == 0 for t in ts) for z in range(1, 16)) for ts in itertools.product(range(16), repeat=3))
four_ok = any(all(any(dot(t, z) for t in ts) for z in range(1, 16)) for ts in itertools.combinations(range(1, 16), 4))
out["reads_on_Z"] = {"every 3 reads leave a nonzero shift unseen": three_fail, "some 4 reads see every shift": four_ok}
json.dump(out, open("false_bridge_check.json", "w"), indent=1)
print(json.dumps(out, indent=1))

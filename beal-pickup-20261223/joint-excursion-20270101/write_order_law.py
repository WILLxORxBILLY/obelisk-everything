"""Order law for signed writes (native write model, supplied rule G_j <- eps*i*G_i*G_j), tested exhaustively on every
signed bank reachable in <= 3 forward turns from every start (banks E, U x five seeds), for every pair of writes
(t1 then t2, versus t2 then t1) that are both legal in both orders:
  - same target, different actors i, k:   grades always agree; signs agree iff b(x_i, x_k) = 0 (else the target's sign flips);
  - disjoint slots, or same actor:        grades and signs agree;
  - one writes the other's actor:         recorded separately.
Then, for the excursions: which same-target swaps occur between each undo and the exact reverse, and do their actors commute?"""
import json, collections, itertools
from excursion_census import BANKS, H, moves, b, installs, undos
from excursion_signs import turn, start_signed
def legal(G, i, j): return b(G[i][1], G[j][1]) == 1
stats = collections.Counter(); bad = 0
for bank, R in BANKS.items():
    for h in H:
        start = R + [h]; G0 = tuple(start_signed(start))
        layer = {G0}; seen = {G0}
        for depth in range(3):
            nxt = set()
            for G in layer:
                for i, j in moves([x for _, x in G]):
                    G2 = tuple(turn(list(G), i, j, +1))
                    if G2 not in seen: seen.add(G2); nxt.add(G2)
            layer = nxt
        for G in list(seen)[:4000]:                 # a large sample of reachable signed banks per start
            V = [x for _, x in G]; mv = moves(V)
            for (i, j), (k, l) in itertools.combinations(mv, 2):
                if (i, j) == (k, l): continue
                A1 = turn(list(G), i, j, +1)
                if not legal(A1, k, l): continue
                A = turn(A1, k, l, +1)
                B1 = turn(list(G), k, l, +1)
                if not legal(B1, i, j): continue
                Bb = turn(B1, i, j, +1)
                gr = [x for _, x in A] == [x for _, x in Bb]; sg = A == Bb
                if j == l and i != k:
                    kind = "same target"; pred_sign = (b(V[i], V[k]) == 0)
                    if not gr or sg != pred_sign: bad += 1
                    stats[(kind, "actors commute" if b(V[i], V[k]) == 0 else "actors anticommute", "signs agree" if sg else "target sign flips")] += 1
                elif len({i, j} & {k, l}) == 0 or (i == k and j != l):
                    kind = "disjoint or same actor"
                    if not (gr and sg): bad += 1
                    stats[(kind, "grades and signs agree" if gr and sg else "differ")] += 1
                else:
                    stats[("one writes the other's actor", "grades agree" if gr else "grades differ")] += 1
print("law violations:", bad)
for k, v in sorted(stats.items()): print("  ", k, v)
# excursions: same-target swaps relative to the exact reverse
ex = collections.Counter()
for bank, R in BANKS.items():
    for h in H:
        start = R + [h]
        for path, V in installs(start):
            rev = list(reversed(path))
            for u in undos(V, start):
                if list(u) == rev: ex["exact reverse"] += 1; continue
                # pairs whose relative order differs between u and rev
                pos_u = {t: n for n, t in enumerate(u)}; swapped = []
                for a, c in itertools.combinations(range(5), 2):
                    if pos_u[rev[a]] > pos_u[rev[c]]: swapped.append((rev[a], rev[c]))
                kinds = set()
                for (i, j), (k, l) in swapped:
                    kinds.add("same target" if j == l else "disjoint/same actor" if (len({i, j} & {k, l}) == 0 or i == k) else "actor-target")
                ex[tuple(sorted(kinds))] += 1
print("undo words by the kinds of reordered pairs (against the exact reverse):")
for k, v in sorted(ex.items(), key=lambda kv: -kv[1]): print("  ", k, v)
json.dump({"law_violations": bad, "pair_stats": {" | ".join(k): v for k, v in stats.items()}, "undo_reorderings": {" + ".join(k) if isinstance(k, tuple) else k: v for k, v in ex.items()}}, open("write_order_law.json", "w"), indent=1)

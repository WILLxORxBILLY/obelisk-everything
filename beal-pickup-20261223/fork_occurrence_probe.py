import io, contextlib, numpy as np
src = open('fork_occurrence.py').read().split('print("\\n== the several-move cases')[0]
src = src.replace('print(f"Sp(4,2)', 'pass  # print(f"Sp(4,2)')
with contextlib.redirect_stdout(io.StringIO()):
    exec(src)
def info(fi, cost):
    K = [k for k in range(N) if (int(Kmask[fi]) >> k) & 1]
    rep = lambda y: min(y ^ k for k in K)
    reps = sorted({rep(x) for x in range(N)})
    acts = {}
    for g in G:
        if dist[g] != cost: continue
        if any(((fi >> g[x]) & 1) != ((fi >> x) & 1) for x in range(N)): continue
        act = tuple(rep(g[r]) for r in reps)
        if act != tuple(reps): acts.setdefault(act, g)
    sym = [h for h in G if len({((fi >> h[x]) & 1) ^ ((fi >> x) & 1) for x in range(N)}) == 1]
    return K, reps, acts, sym
shown = 0
from collections import Counter
feat = Counter()
for c in (1, 2):
    idx = np.where(best_cost == c)[0]
    for fi in idx[count_at[idx] > 1]:
        fi = int(fi); K, reps, acts, sym = info(fi, c)
        if len(acts) < 2: continue
        rep = lambda y: min(y ^ k for k in K)
        memact = lambda g: tuple(rep(g[x]) for x in range(N))
        inv = lambda h: tuple(sorted(range(N), key=lambda x: h[x]))
        cands = list(acts.values())
        orbit = {memact(tuple(h[cands[0][inv(h)[x]]] for x in range(N))) for h in sym}
        if {memact(g) for g in cands} <= orbit: continue
        # features of each candidate: moved memory states split by answer value
        rows = []
        for act, g in acts.items():
            mv = [r for r, a in zip(reps, act) if r != a]
            ones = sum((fi >> r) & 1 for r in mv)
            rows.append((len(mv) - ones, ones))
        feat[tuple(sorted(rows))] += 1
        if shown < 2:
            shown += 1
            print(f"f = {fi:016b} (cost {c}), K_f = {K}, {len(reps)} memory states, answers on them {[(fi >> r) & 1 for r in reps]}")
            for act, g in acts.items():
                print("   move on memory:", dict((r, a) for r, a in zip(reps, act) if r != a))
print("candidates' moved states (answer 0 moved, answer 1 moved), by pattern, over the non-symmetric cases:")
for k, v in feat.most_common(8): print(" ", k, v)
print("cases where this split singles out one move as moving fewest states of the minority answer:", "see text")

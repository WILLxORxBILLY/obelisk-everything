"""Fork's open question: why must the uniquely determined answer-preserving turn occur?

Conditions on a step g (a word of F18 turns, i.e. an element of Sp(4,2)) for a function f on
GF(2)^4, with memory V/K_f:
  (i)   keeps the answer:       f o g = f                       (F15: the required query survives)
  (ii)  erases nothing:         a single determined step, not a mixture over a hidden actor
                                (section 7g: erasure = spread over the hidden actor)
  (iii) enacts something:       g is not the identity on the memory V/K_f
  minimality (step 5):          least number of turns
Census over all 65,536 functions: least cost of a step meeting (i) and (iii); how many distinct
memory actions at that cost.  Then a check of (ii) on the memory.
"""
import numpy as np, time
from collections import Counter
m, N = 2, 16
def Bf(x, y):
    s = 0
    for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
    return s
# the group as permutations of the 16 cases, with least number of turns
turns = [tuple(x ^ (a if Bf(a, x) else 0) for x in range(N)) for a in range(1, N)]
I = tuple(range(N)); dist = {I: 0}; frontier = [I]
while frontier:
    nxt = []
    for g in frontier:
        for t in turns:
            h = tuple(t[g[x]] for x in range(N))
            if h not in dist: dist[h] = dist[g] + 1; nxt.append(h)
    frontier = nxt
G = sorted(dist, key=lambda g: dist[g])
print(f"Sp(4,2): {len(G)} maps; by least number of turns {dict(sorted(Counter(dist.values()).items()))}")

F = np.arange(1 << N, dtype=np.int64)                       # all functions as 16-bit integers
bit = lambda arr, x: (arr >> x) & 1
def permute(arr, p):                                         # (f o p)(x) = f(p(x))
    out = np.zeros_like(arr)
    for x in range(N): out |= bit(arr, p[x]) << x
    return out
# invisible variations K_f as a 16-bit mask over k
Kmask = np.zeros_like(F)
for k in range(N):
    Kmask |= (permute(F, [x ^ k for x in range(N)]) == F).astype(np.int64) << k
best_cost = np.full(F.shape, 99); count_at = np.zeros(F.shape, dtype=np.int64)
t0 = time.time()
for g in G:
    c = dist[g]
    keeps = permute(F, g) == F
    disp = 0
    for x in range(N): disp |= 1 << (g[x] ^ x)
    moves = (disp & ~Kmask) != 0
    ok = keeps & moves
    better = ok & (c < best_cost)
    best_cost[better] = c; count_at[better] = 0
    same = ok & (c == best_cost)
    count_at[same] += 1
print(f"[{time.time()-t0:.0f}s]")
# distinct memory actions at least cost, computed directly for functions with more than one map at that cost
def memory_actions(fi, cost):
    K = [k for k in range(N) if (int(Kmask[fi]) >> k) & 1]
    acts = set()
    for g in G:
        if dist[g] != cost: continue
        if any(((fi >> g[x]) & 1) != ((fi >> x) & 1) for x in range(N)): continue
        act = tuple(min(g[x] ^ k for k in K) for x in range(N))
        if any(act[x] != min(x ^ k for k in K) for x in range(N)): acts.add(act)
    return len(acts)
print("\nleast cost of a step that keeps the answer and moves the memory, over all 65,536 functions:")
for c in sorted(set(best_cost.tolist())):
    sel = best_cost == c
    print(f" cost {c if c < 99 else 'none'}: {int(sel.sum())} functions")
uniq = {}
for c in sorted(set(best_cost.tolist())):
    if c == 99: continue
    idx = np.where(best_cost == c)[0]
    one = int((count_at[idx] == 1).sum())
    many = idx[count_at[idx] > 1]
    distinct = Counter(memory_actions(int(fi), c) for fi in many)
    uniq[c] = (one, distinct)
    print(f" cost {c}: exactly one map {one}; several maps {len(many)}, of which with one memory action "
          f"{distinct.get(1, 0)} and with several memory actions {sum(v for k, v in distinct.items() if k > 1)}")
none = int((best_cost == 99).sum())
const = int(((F == 0) | (F == (1 << N) - 1)).sum())
print(f" no such step at any cost: {none} functions (of which constant functions: {const})")

print("\n== (ii) on the memory: a hidden mixture of the neutral step and the unique move erases; a single move does not")
rng = np.random.default_rng(1); worst_pure = 0; least_mix = 1
for fi in rng.choice(np.where((best_cost == 1) & (count_at == 1))[0], 30, replace=False):
    fi = int(fi); K = [k for k in range(N) if (int(Kmask[fi]) >> k) & 1]
    reps = sorted({min(x ^ k for k in K) for x in range(N)})
    g = next(g for g in G if dist[g] == 1 and all(((fi >> g[x]) & 1) == ((fi >> x) & 1) for x in range(N))
             and any(min(g[x] ^ k for k in K) != min(x ^ k for k in K) for x in range(N)))
    Pm = np.zeros((len(reps), len(reps)))
    for i, r in enumerate(reps): Pm[reps.index(min(g[r] ^ k for k in K)), i] = 1
    for lam in (0.0, 0.3, 0.5, 1.0):
        W = lam * np.eye(len(reps)) + (1 - lam) * Pm
        er = max(1 - np.linalg.norm(W @ u) ** 2 for u in np.eye(len(reps)))
        if lam in (0.0, 1.0): worst_pure = max(worst_pure, er)
        else: least_mix = min(least_mix, er)
print(f" 30 functions with a unique turn: largest erasure of a pure step (neutral alone or the move alone) {worst_pure:.1e}; "
      f"least erasure of a true mixture {least_mix:.3f}")

print("\n== the several-move cases: does a second minimality decide them?")
def actions_detail(fi, cost):
    K = [k for k in range(N) if (int(Kmask[fi]) >> k) & 1]
    rep = lambda y: min(y ^ k for k in K)
    reps = sorted({rep(x) for x in range(N)})
    acts = {}
    for g in G:
        if dist[g] != cost: continue
        if any(((fi >> g[x]) & 1) != ((fi >> x) & 1) for x in range(N)): continue
        act = tuple(rep(g[r]) for r in reps)
        if act != tuple(reps): acts[act] = g
    out = []
    for act, g in acts.items():
        moved = sum(1 for r, a in zip(reps, act) if r != a)
        p = dict(zip(reps, act)); order = 1; cur = dict(p)
        while any(cur[r] != r for r in reps):
            cur = {r: p[cur[r]] for r in reps}; order += 1
        out.append((moved, order))
    return out
sel = {"fewest memory states moved": lambda L: min(L)[0], "shortest return (order on memory)": None}
res = Counter(); total = 0
for c in (1, 2):
    idx = np.where(best_cost == c)[0]
    for fi in idx[count_at[idx] > 1]:
        L = actions_detail(int(fi), c)
        if len(L) <= 1: continue
        total += 1
        mv = min(a for a, b in L); od = min(b for a, b in L)
        u_moved = sum(1 for a, b in L if a == mv) == 1
        u_order = sum(1 for a, b in L if b == od) == 1
        u_both = sum(1 for a, b in L if (a, b) == min(L)) == 1
        res["fewest moved"] += u_moved; res["shortest return"] += u_order; res["fewest moved, then shortest return"] += u_both
        res["all moves alike (same moved count and order)"] += len({(a, b) for a, b in L}) == 1
print(f" {total} functions with several least-cost memory moves; decided by:", dict(res))

print("\n== are the several moves exchanged by a symmetry of the answer itself?")
def candidates(fi, cost):
    K = [k for k in range(N) if (int(Kmask[fi]) >> k) & 1]
    rep = lambda y: min(y ^ k for k in K)
    reps = sorted({rep(x) for x in range(N)})
    acts = {}
    for g in G:
        if dist[g] != cost: continue
        if any(((fi >> g[x]) & 1) != ((fi >> x) & 1) for x in range(N)): continue
        act = tuple(rep(g[r]) for r in reps)
        if act != tuple(reps): acts.setdefault(act, g)
    return list(acts.values()), rep
transitive = 0; total = 0
for c in (1, 2):
    idx = np.where(best_cost == c)[0]
    for fi in idx[count_at[idx] > 1]:
        fi = int(fi); cands, rep = candidates(fi, c)
        if len(cands) <= 1: continue
        total += 1
        sym = [h for h in G if len({((fi >> h[x]) & 1) ^ ((fi >> x) & 1) for x in range(N)}) == 1]   # f o h = f or 1 - f
        inv = lambda h: tuple(sorted(range(N), key=lambda x: h[x]))
        memact = lambda g: tuple(rep(g[x]) for x in range(N))
        base = memact(cands[0]); targets = {memact(g) for g in cands}
        reached = set()
        for h in sym:
            hi = inv(h)
            conj = tuple(h[cands[0][hi[x]]] for x in range(N))
            reached.add(memact(conj))
        transitive += targets <= reached
print(f" {total} functions: symmetries of the answer's partition (f o h = f or 1 - f) carry one least-cost move to every other in {transitive}")

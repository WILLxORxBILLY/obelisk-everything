"""Independent recomputation (own code) of the final-bank certification of SIMULTANEOUS-AXIS-INSTALLATION:
ten configurations (banks E, U x five true seeds, the greedy install stated there), each H resident possibly
carrying one common shift z in Z = {z : b(z, g) = 0 for g in 3, 35, 4, 68} (16 shifts): 160 worlds.  A read is a
pair (held H version h', final slot k): b(h' + z, x_k + z [x_k in H]).  Least adaptive depth and least fixed panel
that separate the 10 true worlds from the 150 shifted ones."""
import json, itertools
from excursion_census import b, H, BANKS
def greedy_install(start):
    V = list(start); ops = []
    def step(i, j):
        assert b(V[i], V[j]); V[j] ^= V[i]; ops.append((i, j))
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
    assert len(ops) == 5
    return V
Z = [z for z in range(256) if all(not b(z, g) for g in (3, 35, 4, 68))]
assert len(Z) == 16
worlds = []
for bank, R in BANKS.items():
    for h in H:
        F = greedy_install(R + [h])
        for z in Z:
            ans = tuple(b(hh ^ z, (x ^ z) if x in H else x) for hh in H for x in F)
            worlds.append((z == 0, ans))
T = [w for w in worlds if w[0]]; Fw = [w for w in worlds if not w[0]]
nq = len(worlds[0][1])
# adaptive: least depth of a decision tree separating true from false worlds
from functools import lru_cache
idx_all = tuple(range(len(worlds)))
@lru_cache(maxsize=None)
def solvable(ws, d):
    truth = {worlds[i][0] for i in ws}
    if len(truth) <= 1: return True
    if d == 0: return False
    for q in range(nq):
        a = tuple(i for i in ws if worlds[i][1][q]); c = tuple(i for i in ws if not worlds[i][1][q])
        if a and c and solvable(a, d - 1) and solvable(c, d - 1): return True
    return False
adaptive = next(d for d in range(1, 7) if solvable(idx_all, d))
# fixed panel: least set of reads on which every true world differs from every false world
pairs = [(t, f) for t in T for f in Fw]
def covers(Q): return all(any(t[1][q] != f[1][q] for q in Q) for t, f in pairs)
fixed = next(k for k in range(1, 7) if any(covers(Q) for Q in itertools.combinations(range(nq), k)))
res = {"worlds": len(worlds), "reads available": nq, "least adaptive depth": adaptive, "least fixed panel": fixed}
print(res); json.dump(res, open("certification_check.json", "w"), indent=1)

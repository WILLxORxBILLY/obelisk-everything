# For full sets f admitting no signed core matrix, test whether the
# closure/wheel/oct/switch/faces exclusions already exclude the most relaxed
# case p = g minus f (so that no appeal to the private-row theorem is needed).
import my_six as M
from collections import Counter
tot = Counter(); fails = []
for g in [4060, 4061, 4063, 4095, 8157, 8159, 8191, 15871, 16383, 32767, 5887, 6143, 6142, 5871]:
    A = M.autos(g); seen = set(); c = Counter()
    for f in range(1 << 15):
        if f & ~g or f in seen: continue
        seen |= {M.img(f, t) for t in A}
        if M.signed_space(g, f)[1] is not None: continue
        w = M.why(g, f, g & ~f)
        c[w] += 1
        if w is None: fails.append((g, f))
    print(g, dict(c), flush=True); tot.update(c)
print("total", dict(tot)); print("not excluded by tools:", fails[:20], len(fails))

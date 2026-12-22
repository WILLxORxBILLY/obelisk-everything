# tracker #226. Planted error for lemma_b.py: drop the hypothesis "lambda_x in W"; the test must then find violations.
import random, itertools
import lemma_b
from xla import in_span
orig = lemma_b.in_span
calls = {'n': 0}
def fake(vec, gens, dim):
    # the hypothesis test is the first in_span call made with gens == W; make it always pass
    return True
rnd = random.Random(7)
found = 0
for t in range(300):
    cells, moves, lam, m = lemma_b.instance(rnd)
    if not moves: continue
    # monkeypatch only the hypothesis check: re-implement check without the hypothesis
    from closing import closing_space
    B, labels = closing_space(cells, moves, lam, False)
    li = {l: u for u, l in enumerate(labels)}
    out = {c: [y for (x, y) in moves if x == c] for c in cells}
    bad = False
    for size in range(1, len(cells) + 1):
        for sig in itertools.combinations(cells, size):
            S = set(sig); Ws = [lam[c] for c in sig]
            for x in sig:
                ys = [y for y in out[x] if y not in S]
                for b in B:
                    v = [sum((b[li[('r', x, y)]] * lam[y][a] for y in ys), 0) for a in range(m)]
                    if ys and not in_span(v, Ws, m): bad = True
    found += bad
print("planted (hypothesis dropped): instances with a violation:", found, "-> the test can fail" if found else "-> TEST IS BLIND")

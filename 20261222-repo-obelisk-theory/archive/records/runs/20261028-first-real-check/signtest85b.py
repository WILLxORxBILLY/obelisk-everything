"""tracker #85: the direction check's look error, with and without the paragraph mix (declared generator).

Desk only. The rule holds and every stand is still. A look = q paragraphs; each paragraph's true place is the
stand's place plus N(0, SW) per coordinate (the paragraph mix); one read adds N(0, SR). A window is two looks of
one still stand. Coordinates are classed with t = max(1.96 sqrt(se1^2 + se2^2), STEP / q) (#58 A.1), where se is
(i) A.1's literal jitter-only se = SR / sqrt(q) (SR known), or (ii) the look's own standard error: the sample sd
of its q paragraph values over sqrt(q). Verdicts use signtest85.verdict with n = W.
Run: python3 -I records/runs/20261028-first-real-check/signtest85b.py
"""
import importlib.util
import math
import os
import random

HERE = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location('signtest85', os.path.join(HERE, 'signtest85.py'))
st = importlib.util.module_from_spec(spec)
spec.loader.exec_module(st)

SW, SR, Q, STEP, W, REPS = 0.15, 0.10, 11, 0.1, 61, 2000   # 20,000 overran the 120 s tool limit


def look(rng, q):
    vals = [rng.gauss(0, SW) + rng.gauss(0, SR) for _ in range(q)]
    m = sum(vals) / q
    sd = math.sqrt(sum((v - m) ** 2 for v in vals) / (q - 1))
    return m, SR / math.sqrt(q), sd / math.sqrt(q)


def cls(a, b, which, q):
    se = math.sqrt(a[which] ** 2 + b[which] ** 2)
    t = max(1.96 * se, STEP / q)
    d = b[0] - a[0]
    return -1 if d < -t else (1 if d > t else 0)


def run(which, sw):
    global SW
    SW = sw
    rng = random.Random(85086)
    tally = {}
    for _ in range(REPS):
        table = []
        for _ in range(W):
            h1, h2, d1, d2 = (look(rng, Q) for _ in range(4))
            table.append({'h': cls(h1, h2, which, Q), 'd': cls(d1, d2, which, Q), 'side': 'x', 'writer': 'x'})
        v = st.verdict(table, 'W')[0]
        tally[v] = tally.get(v, 0) + 1
    return ', '.join(f'{k} {100 * n / REPS:.1f}%' for k, n in sorted(tally.items()))


print('tracker #85 | signtest85b.py | rule holds, all stands still; q = 11; one read, jitter 0.10')
for sw in (0.0, 0.05, 0.15):
    print(f'paragraph mix sd {sw}:')
    print(f'   (i)  A.1 literal se (jitter only): {run(1, sw)}')
    print(f'   (ii) the look\'s own standard error: {run(2, sw)}')

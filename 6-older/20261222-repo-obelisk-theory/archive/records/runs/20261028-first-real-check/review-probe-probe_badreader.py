# tracker #85 review probe: a deliberately bad reader. Every stand is still and the rule holds; the reader adds an
# essay-level offset (e.g. tracking each essay's typical paragraph length or vocabulary), constant within an essay,
# sd OFF per coordinate. Governing own-error se, one read per paragraph, paragraph mix 0.15, jitter 0.10.
import sys, math, random, importlib.util
spec = importlib.util.spec_from_file_location('pr', sys.argv[3]);
src = open(sys.argv[3]).read().split('SW_, SR, STEP')[0]
ns = {'__name__': 'x'}; sys.argv = [sys.argv[0], sys.argv[1], sys.argv[2]]; exec(src, ns)
D, stands, st = ns['D'], ns['stands'], ns['st']
SW, SR, STEP = 0.15, 0.10, 0.1
def run(off, reps=400, seed=7):
    rng = random.Random(seed); tally = {}
    for _ in range(reps):
        eoff = {e: {'h': rng.gauss(0, off), 'd': rng.gauss(0, off)} for e in D}
        wins = {}
        for key, lks in stands.items():
            looks = []
            for lk in lks:
                L = {}
                for c in ('h', 'd'):
                    vals = []
                    for e in lk:
                        vals += [eoff[e][c] + rng.gauss(0, SW) + rng.gauss(0, SR) for _ in range(min(D[e]['paragraphs'], 15))]
                    q = len(vals); mu = sum(vals) / q; sd = math.sqrt(sum((v - mu) ** 2 for v in vals) / (q - 1))
                    L[c] = (mu, sd / math.sqrt(q), q)
                looks.append((lk, L))
            for (la, A), (lb, B) in zip(looks, looks[1:]):
                k = (key[0], la, lb)
                if k in wins: continue
                row = {}
                for c in ('h', 'd'):
                    t = max(1.96 * math.sqrt(A[c][1] ** 2 + B[c][1] ** 2), STEP / min(A[c][2], B[c][2]))
                    dd = B[c][0] - A[c][0]; row[c] = -1 if dd < -t else (1 if dd > t else 0)
                wins[k] = row
        v = st.verdict([dict(h=r['h'], d=r['d'], side='x', writer='x') for r in wins.values()], 'W')[0]
        tally[v] = tally.get(v, 0) + 1
    return ', '.join(f'{k} {100*n/reps:.1f}%' for k, n in sorted(tally.items()))
for off in (0.0, 0.05, 0.1, 0.2):
    print(f'still writers, reader essay-level offset sd {off}: {run(off)}')

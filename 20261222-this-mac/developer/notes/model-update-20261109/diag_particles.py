"""[after the check, diagnostic] Does the quadrant score's bias shrink with more particles? Same records (seeds
6000-6019), arm B (fixed lag 10), N = 128 against N = 512, paired against the exact cell-level score at the truth."""
import json, math, sys
sys.path.insert(0, "py")
from field_law_stochastic import StochasticThresholdField
from kinetic_ising import decisions, grad, natural_params
from quadrant_inference import counts, particle_filter
th = natural_params(6.0, 0.5, 0.3)
rows = {128: [], 512: []}
for k in range(6000, 6020):
    f = StochasticThresholdField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=k)
    for _ in range(100):
        f.step()
    cell = grad(th, decisions(f.history, trigger=(10, 0)))
    for N in (128, 512):
        _, sc = particle_filter(counts(f.history), th, N=N, seed=k, lag=10)
        rows[N].append([a - b for a, b in zip(sc, cell)])
    print(k, flush=True)
out = {}
for N, R in rows.items():
    n = len(R)
    out[N] = []
    for c in range(6):
        m = sum(r[c] for r in R) / n
        se = math.sqrt(sum((r[c] - m) ** 2 for r in R) / (n - 1)) / math.sqrt(n)
        out[N].append((round(m, 2), round(se, 2), round(m / se, 2)))
json.dump(dict(summary=out, rows=rows), open("diag-particles.json", "w"), indent=1)
print(json.dumps(out, indent=1))

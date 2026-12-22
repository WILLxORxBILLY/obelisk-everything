"""[After check_quadrant_score_4, diagnostic] Does the quadrant score's bias at the truth on records of the 18:08 law
shrink with more particles? Agent-written 2026-11-09 about 19:45 CST, after that check failed Q2 with a large bias at the
truth (set A, fatigue component -378 +- 55 against the exact cell-level 1.06 +- 2.87). Run once; output in
diag-quadrant-score-4-particles.log. Set A of the check (one theta, one load), its first 10 seeds (6080-6089), the truth
only, fixed lag 10, at 128, 512 and 2,048 particles. Nothing fitted, no data."""
import math
import os
import sys
from multiprocessing import Pool

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "py"))
from integrated_law import IntegratedField                    # noqa: E402
from kinetic_ising import decisions, grad, natural_params     # noqa: E402
from quadrant_inference import counts, particle_filter        # noqa: E402

TH = natural_params(6.0, 0.5, 0.3)


def job(a):
    k, N = a
    f = IntegratedField(chi=0.5, load=0.3, theta=0.9, trigger=(10, 0, 2.0), beta=6.0, seed=k)
    for _ in range(100):
        f.step()
    st = {}
    _, sc = particle_filter(counts(f.history), TH, N=N, seed=k, lag=10, stats=st)
    return k, N, sc, grad(TH, decisions(f.history, trigger=(10, 0))), st["dead"]


if __name__ == "__main__":
    with Pool(6) as p:
        rows = p.map(job, [(k, N) for N in (128, 512, 2048) for k in range(6080, 6090)])
    for N in (128, 512, 2048):
        R = [r for r in rows if r[1] == N]
        line = []
        for c in range(6):
            d = [r[2][c] - r[3][c] for r in R]
            m = sum(d) / len(d)
            se = math.sqrt(sum((x - m) ** 2 for x in d) / (len(d) - 1)) / math.sqrt(len(d))
            line.append("c%d %.1f+-%.1f" % (c, m, se))
        print("N=%4d dead=%d  estimate minus exact cell-level score, mean +- se over 10 records:" % (N, sum(r[4] for r in R)),
              "  ".join(line), flush=True)

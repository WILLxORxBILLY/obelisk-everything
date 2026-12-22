"""How the symmetric poles (Billy's Ruling 2, 2026-11-09 18:08 CST) change one triggered episode at the declared
constants. Agent-written 2026-11-09, after the ruling; run once, output in diag-symmetric-poles.log. Nothing fitted,
no data. Standard library only.

Same field, seed and trigger (2.0 into M at cell 0, moment 10), stepped 300 moments without the clock, under the law of
before (symmetric_poles=False) and the 18:08 law (kappa_MK = kappa_K = 0.5), with lesser kappa_MK for comparison.
Reported per setting (zero noise: one run; beta = 20: mean over seeds 0-19): movement and counter firings over the 300
moments, the largest content any cell newly read in one moment, and how many units are lit at moment 300.
"""
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "py"))
from integrated_law import IntegratedField          # noqa: E402

LAWS = {"pi=1": None,
        "slow": dict(pi0=0.3, alpha=3.0, gamma=0.05, lam=0.05, kappa_pi=0.1),
        "fast": dict(pi0=0.3, alpha=3.0, gamma=0.2, lam=0.2, kappa_pi=0.1)}


def one(law, beta, seed, **kw):
    f = IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=beta, seed=seed,
                        pi_law=dict(law) if law else None, **kw)
    big = 0.0
    for _ in range(300):
        f.step()
        big = max(big, max(f.order.read(i, f.s, "all") - f.read_prev["all"][i] for i in range(24)))
    M, K = f.history["M"], f.history["K"]
    return sum(map(sum, M)), sum(map(sum, K)), big, sum(M[300]) + sum(K[300])


if __name__ == "__main__":
    print("setting".ljust(34), "M firings", "K firings", "max new read", "lit at 300")
    for name, law in LAWS.items():
        for beta in (None, 20.0):
            for label, kw in (("before (no cross term)", dict(symmetric_poles=False)),
                              ("18:08, kappa_MK = 0.5", {}),
                              ("kappa_MK = 0.25", dict(kappa_MK=0.25)),
                              ("kappa_MK = 0.1", dict(kappa_MK=0.1))):
                seeds = [0] if beta is None else range(20)
                rs = [one(law, beta, s, **kw) for s in seeds]
                m = [sum(r[k] for r in rs) / len(rs) for k in range(4)]
                print(f"{name:5s} beta={str(beta):5s} {label:24s} {m[0]:9.1f} {m[1]:9.1f} {m[2]:12.1f} {m[3]:10.1f}",
                      flush=True)

"""The endogenous-pi filter's log estimate against particle count on two 60-moment quadrant records (QI9's first form),
and the exact enumeration behind QI9. Agent-written 2026-11-09 [after the change, diagnostic; nothing declared, nothing
fitted]. Every number of LAW-AS-NETWORK §10.5 is from this.
Usage: python3 -E -s -B diag_filter_endogenous_particles.py > diag-filter-endogenous-particles.log"""
import itertools, math, os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "py"))
from integrated_law import IntegratedField
from kinetic_ising import decisions_pi, plain, loglik, natural_params
from quadrant_inference import particle_filter, counts
law = dict(pi0=0.3, alpha=3.0, gamma=0.2, lam=0.2, kappa_pi=0.1, order="close_then_open", excitation="multiplicative")
th = natural_params(6.0, 0.5, 0.3)
for seed in (23, 22):
    f = IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=seed, pi_law=law)
    for _ in range(60): f.step()
    cell = loglik(th, plain(decisions_pi(f.history, law, trigger=(10, 0, 2.0))))
    tot = sum(map(sum, f.history["M"])) + sum(map(sum, f.history["K"]))
    print("seed", seed, "cell-history loglik %.2f" % cell, "firings", tot, flush=True)
    for N in (128, 512, 2048):
        r = ["%.2f" % particle_filter(counts(f.history), th, N=N, seed=sd, trigger=(10, 0, 2.0), pi_law=law)[0] for sd in (2, 3)]
        print("  particles", N, r, flush=True)
# QI9's exact enumeration
f = IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=21, pi_law=law)
for _ in range(30): f.step()
H = f.history
th = natural_params(6.0, 0.4, 0.25)
groups = [[j] for j in range(24) if j not in (5, 6)] + [[5, 6]]
amb = [(X, s) for X in "MK" for s in range(1, 31) if H[X][s][5] + H[X][s][6] == 1]
terms = []
for bits in itertools.product((0, 1), repeat=len(amb)):
    G = {X: [list(r) for r in H[X]] for X in "MK"}
    for (X, s), b in zip(amb, bits):
        G[X][s][5], G[X][s][6] = (1, 0) if b else (0, 1)
    if any(G[X][s][c] and any(G[X][u][c] for u in range(max(0, s - 3), s)) for X in "MK" for s in range(1, 31) for c in (5, 6)):
        continue
    terms.append(loglik(th, plain(decisions_pi(G, law, trigger=(10, 0, 2.0)))))
top = max(terms); logZ = top + math.log(sum(math.exp(x - top) for x in terms))
true = loglik(th, plain(decisions_pi(H, law, trigger=(10, 0, 2.0))))
r = [math.exp(particle_filter(counts(H, groups), th, N=16, groups=groups, seed=sd, trigger=(10, 0, 2.0), pi_law=law)[0] - logZ) for sd in range(40)]
m = sum(r) / 40; se = (sum((x - m) ** 2 for x in r) / 39 / 40) ** 0.5
print("QI9: assignments", 2 ** len(amb), "consistent", len(terms), "true history's share %.3f" % math.exp(true - logZ))
print("QI9: mean Zhat/Z %.4f  se %.4f  min %.3f max %.3f" % (m, se, min(r), max(r)))

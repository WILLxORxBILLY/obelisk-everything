"""The meld's envelope, strongest link and relays under the law since 15:56, measured with EP4 and EP5's own code.
Agent-written 2026-11-09 [after the change, diagnostic; nothing declared, nothing fitted]. Every number of
LAW-AS-NETWORK §8.7's meld table is from this. Usage: python3 -E -s -B diag_meld_under_law.py > diag-meld-under-law.log"""
import cmath, math, os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "py"))
import test_endogenous_pi as T
for name in ("slow, the law", "fast, the law"):
    law = T.LAWS[name]
    f = T.run(law)
    M = f.history["M"]
    prof = {}
    for s in range(30, 100):
        lit = [j for j in range(24) if M[s][j]]
        if len(lit) == 1:
            for d in (-6, -1, 0, 1, 3, 6, 12):
                prof.setdefault(d, []).append(f.pi_hist[s][(lit[0] + d) % 24])
    p = {d: round(sum(v) / len(v), 2) for d, v in prof.items()}
    at, tot, num = T.CoMovingMeld.patch_track(f)
    print(name, "profile", p, "zero noise patch at front", at, "/", tot, "rotation", round(cmath.phase(num) / (2 * math.pi / 24), 3))
    at = tot = 0; num = 0j; relay = {"low": [0, 0], "high": [0, 0]}
    for seed in range(700, 720):
        g = T.run(law, beta=10.0, seed=seed)
        a_, t_, n_ = T.CoMovingMeld.patch_track(g); at += a_; tot += t_; num += n_
        Mg = g.history["M"]
        for s in range(11, 299):
            lit = [j for j in range(24) if Mg[s][j]]
            if len(lit) != 1: continue
            j = lit[0]; gg = g.pi_hist[s][j] * g.pi_hist[s][(j - 1) % 24]
            key = "high" if gg >= 0.7 else ("low" if gg < 0.5 else None)
            if key: relay[key][0] += Mg[s + 1][(j - 1) % 24]; relay[key][1] += 1
    print("   beta 10: patch at front %.3f of %d ; rotation %.3f ; relay high %s (%.3f) low %s" % (
        at / tot, tot, cmath.phase(num) / (2 * math.pi / 24), relay["high"], relay["high"][0] / relay["high"][1], relay["low"]))

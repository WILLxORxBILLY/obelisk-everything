"""PP4 and PP7's quantities under the four combinations of excitation form and link. Agent-written 2026-11-09 [after the change, diagnostic; nothing declared, nothing fitted]. Rerun for the record so
that every number LAW-AS-NETWORK §9.5 quotes from it is in a file. Usage: python3 -E -s -B diag_perception_under_law.py > diag-perception-under-law.log"""
import os
import sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "py"))
from perceived_law import PerceivingField
import test_perception as T
BETA = 6.0
combos = [("additive", "receiver_only"), ("additive", "sender_kept"), ("multiplicative", "receiver_only"), ("multiplicative", "sender_kept")]
for exc, link in combos:
    law = dict(T.LAW, excitation=exc)
    c4 = []
    for seed in range(4):
        f = PerceivingField(chi=0.5, load=0.4, trigger=(10, 0, 2.0), beta=BETA, seed=seed, pi_law=law,
                            load_cell={12: 0.9}, pi_fixed={12: 0.0}, perception=dict(T.PERC, link=link))
        for _ in range(800):
            f.step()
        c4.append((round(f.cnt[(13, 12)][0], 1), round(f.pihat[(13, 12)], 3), sum(map(sum, f.history["M"]))))
    c7 = []
    for beta, TT in ((20.0, 2400), (10.0, 1200)):
        for seed in range(4):
            kw = dict(load_cell={12: 1.0}, pi_fixed={12: 0.0})
            f = PerceivingField(chi=0.5, load=0.3, trigger=None, beta=beta, seed=seed, pi_law=law, perception=dict(T.BAYES, link=link), **kw)
            f.extra.update({(s, 0): 2.0 for s in range(10, TT, 48)})
            for _ in range(TT):
                f.step()
            c7.append((beta, seed, round(f.ccnt[(11, 12)][0], 1), "%.4f" % f.pihat[(11, 12)], "%.4f" % f.pihat[(13, 12)]))
    print(exc, link, "\n  PP4 (n1, pihat, M firings):", c4, "\n  PP7 (beta, seed, m1, pihat11<-12, pihat13<-12):", c7, flush=True)

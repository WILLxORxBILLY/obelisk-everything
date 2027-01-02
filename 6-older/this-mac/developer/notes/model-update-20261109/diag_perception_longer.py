"""PP4 and PP7 under the law with longer records. Agent-written 2026-11-09 [after the change, diagnostic; nothing declared, nothing fitted]. Rerun for the record so
that every number LAW-AS-NETWORK §9.5 quotes from it is in a file. Usage: python3 -E -s -B diag_perception_longer.py > diag-perception-longer.log"""
import os
import sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "py"))
from perceived_law import PerceivingField
import test_perception as T
law = dict(T.LAW, excitation="multiplicative")
for TT in (1600, 3200):
    c4 = []
    for seed in range(4):
        f = PerceivingField(chi=0.5, load=0.4, trigger=(10, 0, 2.0), beta=6.0, seed=seed, pi_law=law,
                            load_cell={12: 0.9}, pi_fixed={12: 0.0}, perception=dict(T.PERC))
        for _ in range(TT):
            f.step()
        c4.append((round(f.cnt[(13, 12)][0], 1), round(f.pihat[(13, 12)], 3)))
    print("PP4 law T", TT, c4, flush=True)
for mult in (2, 4):
    c7 = []
    for beta, TT in ((20.0, 2400 * mult), (10.0, 1200 * mult)):
        for seed in range(4):
            f = PerceivingField(chi=0.5, load=0.3, trigger=None, beta=beta, seed=seed, pi_law=law, perception=dict(T.BAYES),
                                load_cell={12: 1.0}, pi_fixed={12: 0.0})
            f.extra.update({(s, 0): 2.0 for s in range(10, TT, 48)})
            for _ in range(TT):
                f.step()
            c7.append((beta, seed, round(f.cnt[(11, 12)][0], 1), round(f.ccnt[(11, 12)][0], 1), "%.5f" % f.pihat[(11, 12)], "%.5f" % f.pihat[(13, 12)]))
    print("PP7 law x", mult, c7, flush=True)

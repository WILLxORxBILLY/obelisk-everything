"""One-time cross-check of py/compass_spectral.py against numpy and the bridge session's encoder, on CE7's windowed
records. Agent-written 2026-11-09. Runs only under an interpreter that has numpy (the boyd-jeff project's existing venv
was used as a reference; nothing was installed); nothing else in this folder needs numpy. LAW-AS-NETWORK §11.2.
Usage: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -E -s -B diag_compass_numpy.py > diag-compass-numpy.log"""
import json, math, os, sys
import numpy as np
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "py"))
import compass_spectral as ce                      # this folder's, standard library
sys.path.insert(0, "/Users/wrm/Developer/billy/notes/bridge-20261109/py")
import compass_encoder as bce                      # the bridge session's, numpy (read-only)
for o in json.load(open(os.path.join(HERE, "diag-compass-windows.json"))):
    K, p, Y = o["K"], o["p"], np.array(o["Yc"], dtype=float)
    mine = ce.eigvals(K)
    ref = np.linalg.eigvals(np.array(K))
    enc = bce.encode(bce.lag_predictor(Y), p.index(0), 0.0, p.index(18), 270 * math.pi / 180, skip_top=False)
    print("record %d: predictor vs bridge %.2e; eigenvalues vs numpy %.2e; bridge share %.3f direction %d; this share %.3f" % (
        o["seed"], np.abs(np.array(K) - bce.lag_predictor(Y)).max(), max(min(abs(r - m) for m in mine) for r in ref),
        sum(1 for c in range(24) if enc["cells"][c] == p[c]) / 24, enc["direction"], o["share"]))

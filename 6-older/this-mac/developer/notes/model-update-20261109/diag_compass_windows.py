"""CE7's windowed records: placement share and leading eigenvalues per record, saved for the numpy cross-check
(diag_compass_numpy.py). Agent-written 2026-11-09 [after the run, diagnostic]. LAW-AS-NETWORK §11.2.
Usage: python3 -E -s -B diag_compass_windows.py > diag-compass-windows.log"""
import json, math, os, random, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "py"))
import compass_spectral as ce
import test_compass_spectral as T
rng = random.Random(9)
out = []
for seed in range(3):
    X = T.law_record(10.0, 0.5, 6000, 10 + seed)
    Y, s, sizes = [], 0, []
    while s < len(X):
        k = rng.choice([1, 2, 3, 4]); sizes.append(k)
        Y.append([sum(X[u][j] for u in range(s, min(s + k, len(X)))) for j in range(24)]); s += k
    p = T.perm(200 + seed)
    Yc = T.channels(Y, p)
    K = ce.predictor(Yc)
    lam, u = ce.compass_mode(K)
    pl = ce.place(u, {p.index(0): 0.0, p.index(18): 270.0})
    share = sum(1 for c in range(24) if pl["cells"][c] == p[c]) / 24
    ev = sorted(ce.eigvals(K), key=lambda z: -z.real)[:5]
    firings = sum(map(sum, X))
    out.append(dict(seed=10 + seed, share=share, lam=[lam.real, lam.imag], top=[[z.real, z.imag] for z in ev], firings=firings, Yc=Yc, p=p, K=K))
    print(seed, "share", share, "lam %.4f%+.4fi" % (lam.real, lam.imag), "firings", firings, "top5", ["%.3f%+.3fi" % (z.real, z.imag) for z in ev], flush=True)
json.dump(out, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "diag-compass-windows.json"), "w"))

src=open('beal_f18_dynamics.py').read()
head=src.split("# ---- (a)")[0]
f=src[src.index("# ---- (c)"):src.index("stat_ok = True")]
g=src[src.index("# ---- (f)"):src.index("best, tab_ok, mix_ok")]
exec(head); law = lambda j, m: {j - 1: 1 - Fr(1, 2**j), j: (Fr(1, 2**j) + Fr(1, 2**m)) / 2, j + 1: (Fr(1, 2**j) - Fr(1, 2**m)) / 2}
exec(f); exec(g)
for m in list(range(2, 25)) + [32]:
    D = dist_after(m, 2 * m)
    errs = {t: tvinf(D[t]) for t in range(2 * m + 1)}
    tb = min(errs, key=errs.get)
    mix = [Fr(1, 6) * x + Fr(1, 2) * y + Fr(1, 3) * z for x, y, z in zip(D[max(2 * m - 2, 0)], D[2 * m - 1], D[2 * m])]
    tm = tvinf(mix)
    print(m, f"mix {float(tm):.4e} best {float(errs[tb]):.4e} mix*4^m/m {float(tm*4**m/m):.3f} mix<best {tm < errs[tb]}")

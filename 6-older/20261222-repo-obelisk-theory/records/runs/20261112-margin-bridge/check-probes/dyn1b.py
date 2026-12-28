import sys, importlib.util
import numpy as np
s = importlib.util.spec_from_file_location('p2', sys.argv[1]); p2 = importlib.util.module_from_spec(s); s.loader.exec_module(p2)
for g, kap in ((4.05, 3.0), (4.2, 3.0), (4.3, 3.0), (4.4, 3.0), (4.5, 3.0), (3.2, 2.0), (3.35, 2.0)):
    div, lit = p2.rests(g)
    for A in (50.0, 2000.0):
        y1 = p2.one(g, A, 'light', kap, 400.0, list(lit))
        ok, y2 = p2.survives(g, A, 'light', kap, Tatt=400.0, Trel=4000.0)
        print(f'gam {g} kap {kap} A {A:g}: under attack rho {y1[0]:.4f} e {y1[1]:.4f} | unattacked divide rho {div[0]:.4f} e {div[1]:.4f} lit rho {lit[0]:.4f} | after release 4000: rho {y2[0]:.2e} e {y2[1]:.2e} {"lit" if ok else "tipped"}')

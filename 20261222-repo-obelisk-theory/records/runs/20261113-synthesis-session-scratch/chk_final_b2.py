import sys
sys.path.insert(0, '/private/tmp/claude-501/-Users-will-Developer-obelisk/6594689d-5c8a-40be-a9cc-7d0156db8cfa/scratchpad')
from chk_final_engine import Model

h = float(sys.argv[1]); n = 6
cases = [('nopull', 0.0, True, True), ('both', 10.0, True, True),
         ('across', 10.0, True, False), ('down', 10.0, False, True)]
for name, th, ac, dn in cases:
    m = Model(n, 20, 3, gamma=4, kappa=1.0, lam=0.75, mu=0.0, theta=th, across=ac, down=dn)
    u, s = m.even_start(50); U0 = m.U(u)
    tmax = 5.0 if name == 'down' else 1.0
    marks = [0.05, 0.25, 1.0, 5.0]
    nsteps = int(round(tmax * n * n / h)); out = {}
    for k in range(1, nsteps + 1):
        u, s = m.step(u, s, h)
        t = k * h / n**2
        for tm in marks:
            if abs(t - tm) < 1e-9:
                out[tm] = (m.G(u) / m.U(u), n * n * m.Lam(u) / U0, m.Mcore(u), m.U(u) / U0)
    for tm in sorted(out):
        M, L, Mc, Ur = out[tm]
        print('%-7s t=%-5g M=%.5f n2Lam/U0=%.5f Mcore=%.5f U/U0=%.6f' % (name, tm, M, L, Mc, Ur), flush=True)

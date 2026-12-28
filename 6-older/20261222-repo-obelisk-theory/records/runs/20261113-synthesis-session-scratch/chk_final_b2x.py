import sys
sys.path.insert(0, '/private/tmp/claude-501/-Users-will-Developer-obelisk/6594689d-5c8a-40be-a9cc-7d0156db8cfa/scratchpad')
from chk_final_engine import Model
n = 6
mode = sys.argv[1]; h = float(sys.argv[2])
if mode == 'scan':
    m = Model(n, 20, 3, gamma=4, mu=0.0, theta=0.0)
    u, s = m.even_start(50); U0 = m.U(u)
    for k in range(1, int(round(0.1 * 36 / h)) + 1):
        u, s = m.step(u, s, h)
        t = k * h / 36
        if k % 5 == 0:
            print('t=%.4f n2Lam/U0=%.4f' % (t, 36 * m.Lam(u) / U0))
else:
    ac, dn = (True, False) if mode == 'across' else (True, True)
    m = Model(n, 20, 3, gamma=4, mu=0.0, theta=10.0, across=ac, down=dn)
    u, s = m.even_start(50); U0 = m.U(u)
    for k in range(1, int(round(36 / h)) + 1):
        u, s = m.step(u, s, h)
        t = k * h / 36
        for tm in (0.05, 0.25, 1.0):
            if abs(t - tm) < 1e-9:
                print('%s h=%g t=%g M=%.5f n2Lam/U0=%.5f' % (mode, h, tm, m.G(u) / m.U(u), 36 * m.Lam(u) / U0), flush=True)

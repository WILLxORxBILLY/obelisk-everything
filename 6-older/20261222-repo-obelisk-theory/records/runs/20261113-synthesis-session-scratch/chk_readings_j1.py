import sys, math
sys.path.insert(0, '/private/tmp/claude-501/-Users-will-Developer-obelisk/6594689d-5c8a-40be-a9cc-7d0156db8cfa/scratchpad')
from chk_readings_model import *

def rest(join, gamma, n=6, Rmax=6, mu=1/9, alpha=1.0, extra=None, m_end=400, h=0.05):
    L = Lat(n, Rmax); L.setM('even')
    E = gamma if join == 1 else gamma / mu
    u = [E * x for x in L.a]; sig = [1.0] * n
    P = dict(join=join, gamma=gamma, mu=mu, alpha=alpha)
    if extra: P.update(extra)
    u, sig, _ = run(L, u, sig, P, m_end, h, tol=1e-11)
    du, ds, made, take = rhs(L, u, sig, P)
    me = measures(L, u)
    return L, u, sig, me, made, take

if __name__ == '__main__':
    print('core count', sum(L for L in [0]) if False else '')
    L, u, sig, me, made, take = rest(1, 6.0)
    print('J1 g6', me, 'made', made, 'stores', min(sig), max(sig), 'muU', me['U'] / 9, 'Lam/mu', me['Lam'] * 9, 'U-Uc', me['U'] - me['Uc'])
    n = 6
    def phi(i):
        num = sum(u[L.idx[(i, j)]] for j in range(n)); den = sum(L.a[L.idx[(i, j)]] for j in range(n)); return num / den
    for i in (6, 8, 11, 16):
        print('phi ratio', i + 1, i, phi(i + 1) / phi(i), 'loglen', -1 / math.log(phi(i + 1) / phi(i)))
    print('far', 1 / math.acosh(1 + (1 / 9) / 2))
    # b values in core
    r, arr, b = bvals(L, u, sig, 1)
    print('b core min/max', min(b[q] for q in range(L.N) if L.core[q]), max(b[q] for q in range(L.N) if L.core[q]))
    for g in (4.0, 12.0):
        L, u, sig, me, made, take = rest(1, g)
        print('J1 g', g, me)
    for g in (3.75, 3.76):
        L, u, sig, me, made, take = rest(1, g, m_end=1500)
        print('J1 lg test', g, me['U'])
    L, u, sig, me, made, take = rest(2, 12.0, m_end=800)
    print('J2 a1 g12', me, 'take', take, 'made', made, 'stores', min(sig), max(sig), 'muU', me['U'] / 9)
    print('J2 rest identity: lam/kap sum omega sigma', 0.75 * sum(L.omega[k] * sig[k] for k in range(6)))
    r, arr, b = bvals(L, u, sig, 2)
    print('J2 b core min/max', min(b[q] for q in range(L.N) if L.core[q]), max(b[q] for q in range(L.N) if L.core[q]))

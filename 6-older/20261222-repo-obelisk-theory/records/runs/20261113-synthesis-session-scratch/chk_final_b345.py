import sys
sys.path.insert(0, '/private/tmp/claude-501/-Users-will-Developer-obelisk/6594689d-5c8a-40be-a9cc-7d0156db8cfa/scratchpad')
from chk_final_engine import Model

def settle(m, u, s, h, tol=1e-11, mmax=200000):
    mm = 0.0
    while mm < mmax:
        for _ in range(200):
            u, s = m.step(u, s, h); mm += h
        du, ds = m.deriv(u, s)
        res = max(max(abs(v) for v in du) / max(u), max(abs(v) for v in ds))
        if res < tol:
            break
    return u, s, mm, res

h = float(sys.argv[1]); which = sys.argv[2]
n = 6
if which == 'b3':
    for gam in (3.76, 4.0, 12.0):
        m = Model(n, 9, 1, gamma=gam, mu=1/9)
        u, s = m.top_start(gam)
        u, s, mm, res = settle(m, u, s, h)
        print('B3 gamma=%g m=%.0f res=%.1e Mcore=%.5f M=%.5f Lambda=%.6f U=%.6g r=%s' % (
            gam, mm, res, m.Mcore(u), m.G(u) / m.U(u), m.Lam(u), m.U(u),
            ' '.join('%.4f' % v for v in s)), flush=True)
elif which == 'b4':
    for gam in (8.59, 12.0):
        m = Model(n, 6, 2, gamma=gam, mu=1/9, alpha=1.0)
        u, s = m.top_start(1.0 * gam / (1/9))
        u, s, mm, res = settle(m, u, s, h)
        T = m.taking(u, s); mk = m.made(u, s)
        print('B4 gamma=%g m=%.0f res=%.1e taking=%.6g made=%.6g ratio=%.5f U=%.6g r=%s' % (
            gam, mm, res, T, mk, T / mk, m.U(u), ' '.join('%.4f' % v for v in s)), flush=True)
elif which == 'b5':
    m = Model(n, 6, 3, gamma=4, mu=1/9, theta=1.0)
    u, s = m.even_start(50); U0 = m.U(u)
    N = int(round(3 * n * n / h))
    # integrate Lambda with Simpson using step-endpoint values plus RK4 midpoint? use trapezoid on fine grid
    acc = 0.0; Lprev = m.Lam(u)
    for k in range(N):
        u, s = m.step(u, s, h)
        L = m.Lam(u); acc += 0.5 * h * (Lprev + L); Lprev = L
    print('B5 h=%g int Lambda dm / U0 = %.5f  U(3)/U0=%.5f Ucore(3)/U0=%.5f' % (
        h, acc / U0, m.U(u) / U0, m.Ucore(u) / U0), flush=True)

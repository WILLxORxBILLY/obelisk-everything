import sys, time
from chk_join2_lens_model import Model
def rest(alpha, gamma, Rmax=6, T=400, dt=0.05, **kw):
    m = Model(6, Rmax=Rmax, alpha=alpha, **kw)
    m.build_outside()
    E = m.tau*gamma/m.mu
    u = [E*x for x in m.a]; sig=[1.0]*6
    t0=time.time()
    u, sig = m.rk4(u, sig, gamma, dt, int(T/dt))
    meas_int = m.measures(u, sig, gamma)
    z = sig + [u[q] for q in m.core]
    z, ok = m.newton(z, gamma=gamma)
    uf = m.full_from_core(z[6:]); sf = z[:6]
    meas = m.measures(uf, sf, gamma)
    return m, meas_int, meas, ok, time.time()-t0
for alpha, gamma in [(1,12),(1,8.59),(4,6),(12,2.56)]:
    m, mi, me, ok, tt = rest(alpha, gamma)
    print(alpha, gamma, 'newton ok', ok, 'time', round(tt,1))
    print('  integrated(m=400): U %.5f Uc %.5f res %.2e' % (mi['U'], mi['Uc'], mi['res']))
    print('  rest: U %.6f Uc %.6f Mc %.5f M %.5f Lam %.6f take %.6f made %.6f muU %.6f res %.1e' % (me['U'],me['Uc'],me['Mc'],me['M'],me['Lam'],me['take'],me['made'],me['muU'],me['res']))
    print('  stores', ['%.4f'%s for s in me['sig']])
    print('  checks: take - lam/kap sum om sig = %.2e ; made-muU-take = %.2e ; Lam - mu(U-Uc) = %.2e' % (
        me['take'] - m.lam/m.kappa*sum(o*s for o,s in zip(m.omega, me['sig'])), me['made']-me['muU']-me['take'], me['Lam']-m.mu*(me['U']-me['Uc'])))

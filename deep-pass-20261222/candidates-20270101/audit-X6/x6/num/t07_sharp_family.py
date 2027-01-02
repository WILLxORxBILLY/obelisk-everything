"""T07: Theorem 2(c): the family sqrt(1-3e)|000> + sqrt(e)(|011>+|101>+|110>), from the state vector (own code).
Covariance from the state, GM2 from the state vector and from Theorem 1, S from the covariance; exact check of the Theorem 5 formulas;
and the ratio 16 GM2 / S as e -> 0, in mpmath via Theorem 5's closed form and the covariance entries computed exactly."""
import numpy as np, sys, mpmath as mp
sys.path.insert(0, '.')
from fg import *
def state(e, amps=None):
    psi = np.zeros(8, complex)
    # basis index = 4*nA + 2*nB + nC (A is the first qubit in the Jordan-Wigner order)
    psi[0] = np.sqrt(1 - 3*e); psi[3] = np.sqrt(e); psi[5] = np.sqrt(e); psi[6] = np.sqrt(e)
    return psi
print(' e          GM2(sv)            GM2(thm1)          GM2(thm5)          S(cov)             6a^2(1-a)^2        16GM2/S')
for e in [0.2, 0.1, 0.05, 1e-2, 1e-3, 1e-4, 1e-5]:
    psi = state(e)
    G = cov_from_state(psi, 3)
    sv = gm2_statevector(psi, 1, 1, 1)
    g1 = gm2_cov(G, 1, 1)
    p0, p1, p2, p3 = 1-3*e, e, e, e
    Z5 = (p0**2+p1**2+p2**2+p3**2)**2 + 16*p0*p1*p2*p3
    EA = (p0+p1)**2 + (p2+p3)**2; EB = (p0+p2)**2 + (p1+p3)**2; EC = (p0+p3)**2 + (p1+p2)**2
    g5 = -0.5*np.log(Z5/(EA*EB*EC))
    S = rhs_S(G, 1, 1, 1); al = 1 - 4*e
    print('%-10.0e %.15e %.15e %.15e %.15e %.15e %.12f' % (e, sv['gm2'], g1, g5, S, 6*al**2*(1-al)**2, 16*sv['gm2']/S))
# high precision: Theorem 5 closed form for GM2 (checked above against the state vector) and S = 6 a^2 (1-a)^2 (checked above)
mp.mp.dps = 50
print('\nmpmath, 50 digits, ratio 16 GM2 / (6 a^2 (1-a)^2) and the claimed upper factor 4(3+2a+a^2)/(3(1+4a^3+3a^4)):')
for k in range(2, 16, 2):
    e = mp.mpf(10)**(-k); a = 1 - 4*e
    lr = mp.log((1+a**2)**3/(1+4*a**3+3*a**4))
    ratio = 8*lr/(6*a**2*(1-a)**2)
    print('e=1e-%02d  ratio = %s   factor = %s' % (k, mp.nstr(ratio, 20), mp.nstr(4*(3+2*a+a**2)/(3*(1+4*a**3+3*a**4)), 20)))
# the Theorem 5 formulas against the state vector for random amplitudes with phases (fixed parity even)
rng = np.random.default_rng(3); worst = 0
for t in range(200):
    pr = rng.dirichlet([0.5]*4); ph = np.exp(2j*np.pi*rng.random(4))
    psi = np.zeros(8, complex); psi[[0,3,5,6]] = np.sqrt(pr)*ph
    sv = gm2_statevector(psi, 1, 1, 1)
    p0,p1,p2,p3 = pr
    Z5 = (pr**2).sum()**2 + 16*p0*p1*p2*p3
    EA = (p0+p1)**2+(p2+p3)**2; EB = (p0+p2)**2+(p1+p3)**2; EC = (p0+p3)**2+(p1+p2)**2
    worst = max(worst, abs(sv['Z'] - Z5), abs(sv['EA']-EA), abs(sv['EB']-EB), abs(sv['EC']-EC))
print('\nTheorem 5 formulas vs state vector, 200 random even states with phases: worst difference %.2e' % worst)

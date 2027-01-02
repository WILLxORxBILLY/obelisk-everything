"""S9: hand gradient vs complex-step derivative of V (no subtraction error), states 1% from the edges (tracker #226)."""
import numpy as np
from s9 import make, V, gradV
rng = np.random.default_rng(99); worst = 0
for _ in range(2000):
    nx, nk = rng.integers(1, 6), rng.integers(1, 5); p = make(nx, nk)
    e = p['gam'] * rng.uniform(.01, .99, nx); s = rng.uniform(.01, .99, nk); h = 1e-30
    ge, gs = gradV(p, e, s)
    ge2 = np.array([V(p, e + 1j*h*np.eye(nx)[i], s).imag / h for i in range(nx)])
    gs2 = np.array([V(p, e, s + 1j*h*np.eye(nk)[k]).imag / h for k in range(nk)])
    worst = max(worst, np.max(np.abs(np.r_[ge-ge2, gs-gs2]) / (1 + np.abs(np.r_[ge, gs]))))
print('S9 interior gradient check (complex step), max relative mismatch:', worst)

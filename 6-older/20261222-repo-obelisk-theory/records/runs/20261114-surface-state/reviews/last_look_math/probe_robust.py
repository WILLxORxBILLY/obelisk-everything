"""tracker #226. Is the complex pair of the probe a finite-difference artefact? Recompute the matrix of
slopes with several steps and an independent analytic Jacobian, at the worst pace found."""
import sys, numpy as np
sys.path.insert(0, '../../VERIFICATION')
from check_landscape import setup
from probe_reply_tables import field, rest_and_slopes
g, k, l = 6.0, 2.0, 0.3
def analytic_J(S, L, x):
    P, n = S['P'], S['n']; a, K, area = S['a'], S['K'], S['area']
    e, s = x[:P], x[P:]
    A = K.T @ (a * e); feed = L.T @ a
    b = L @ (s * A / feed); dphi = g / (1 + b) ** 2
    dA_de = K.T * a                      # n x P
    db_de = L @ np.diag(s / feed) @ dA_de  # P x P
    db_ds = L @ np.diag(A / feed)          # P x n
    J = np.zeros((P + n, P + n))
    J[:P, :P] = dphi[:, None] * db_de - np.eye(P)
    J[:P, P:] = dphi[:, None] * db_ds
    J[P:, :P] = (k * (1 - s) / area)[:, None] * dA_de
    J[P:, P:] = np.diag(-k * A / area - l)
    return J
rng = np.random.default_rng(11)
for n in (3, 4):
    S = setup(n, 'two'); P = S['P']
    for name, L in [("shadow", setup(n, 'band_even')['K']), ("random", rng.random((P, n)) + 0.05)]:
        x, res, J = rest_and_slopes(S, L, g, k, l)
        Ja = analytic_J(S, L, x)
        r2 = np.random.default_rng(3); best, bt = 0, None
        for _ in range(4000):
            tau = 10 ** r2.uniform(-2, 2, P); D = np.concatenate([tau, np.ones(n)])
            ev = np.linalg.eigvals(D[:, None] * Ja); w = np.max(np.abs(ev.imag) / np.abs(ev))
            if w > best: best, bt = w, D
        ev = np.linalg.eigvals(bt[:, None] * Ja); i = np.argmax(np.abs(ev.imag))
        print(f'n={n} {name}: |J_fd - J_analytic|max = {np.max(np.abs(J - Ja)):.1e}; worst rel imag (analytic J) = {best:.3e}; '
              f'eigenvalue {ev[i]:.4e}; same pace, finite-difference J: {np.max(np.abs(np.linalg.eigvals(bt[:, None] * J).imag)):.3e}')

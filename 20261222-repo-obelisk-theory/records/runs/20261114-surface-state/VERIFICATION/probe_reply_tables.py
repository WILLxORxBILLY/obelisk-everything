"""A probe for NEXT_DECISIVE_STEP.md, not a result.  tracker #226.

Agent-written 2026-11-14, after the closing check of this run.  Floats (numpy, scipy).  Not part of
run_all.py.  The two reviewers of the last look ran it and reproduced its numbers
(reviews/last_look_math.md, reviews/last_look_wording.md); the argument it serves is a sketch.
Candidate mathematics about the records' trunk (record C-080), which is an instrument of the
records and not Will's theory; adopts nothing.

The question it serves (NEXT_DECISIVE_STEP.md): what fixes the reply a place is answered with?  S9 gives
the trunk a quantity that every run climbs, whatever the paces, and its proof uses that the reply is
shared out by the table by which the sendings landed.  This probe replaces that table by others.

What it can show.  Call a quantity "of S9's kind" when it is a twice differentiable function of the
state, does not involve the paces, and in every coordinate (each place's amount, each store) the
product of the quantity's slope and that coordinate's rate of change is never negative.  At a resting
state the law's matrix of slopes is then (a positive diagonal matrix carrying the paces) x (a
non-negative diagonal matrix) x (a symmetric matrix), provided the law is differentiable there, the
conditions hold nearby, and the quantity's slope has a non-zero first-order part in every coordinate
there; such a product has real eigenvalues for every choice of positive paces.  (An argument sketched
in NEXT_DECISIVE_STEP.md; it is not proved in this run.)  So a complex pair of eigenvalues, for some
choice of paces, says the reply has no quantity of that kind, with that provision, near that state.
Real eigenvalues for every choice say nothing.  The kind is narrower than what the next step's
question (a) asks about.

What it does.
  1. On three and four bands, landing by two points, gamma = 6, kappa = 2, lam = 0.3, nothing fed in:
     for four tables that share out the reply, it finds the lit resting state reached from one start
     and, for 2000 random choices of paces between 0.01 and 100, the largest imaginary part of an
     eigenvalue of the matrix of slopes, relative to the eigenvalue's size.
  2. For the landing table with each place's row multiplied by its own positive number c_x, it checks
     at random states that the quantity V of S9, with a_x / c_x in place of a_x in its cost term, has
     in every coordinate a slope of the sign of that coordinate's rate.

Run:  python -B probe_reply_tables.py
"""
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import fsolve

from check_landscape import setup


def field(S, L, e, s, gamma, kappa, lam, tau):
    """The trunk's law with the reply shared out by the table L (L = S['K'] is the trunk)."""
    A = S['K'].T @ (S['a'] * e)
    feed = L.T @ S['a']
    b = L @ (s * A / feed)
    return np.concatenate([tau * (gamma * b / (1 + b) - e), kappa * (1 - s) * A / S['area'] - lam * s])


def rest_and_slopes(S, L, gamma, kappa, lam):
    P, n = S['P'], S['n']
    one = np.ones(P)
    f = lambda t, x: field(S, L, x[:P], x[P:], gamma, kappa, lam, one)
    sol = solve_ivp(f, (0, 4000), np.concatenate([0.6 * gamma * one, 0.6 * np.ones(n)]), method='LSODA',
                    rtol=1e-10, atol=1e-12)
    x = fsolve(lambda x: f(0, x), sol.y[:, -1], xtol=1e-13)
    J = np.zeros((P + n, P + n))
    h = 1e-6
    for c in range(P + n):
        d = np.zeros(P + n)
        d[c] = h
        J[:, c] = (f(0, x + d) - f(0, x - d)) / (2 * h)
    return x, float(np.max(np.abs(f(0, x)))), J


def worst_imaginary(J, P, rng, trials=2000):
    worst = 0.0
    for _ in range(trials):
        tau = 10 ** rng.uniform(-2, 2, P)
        D = np.concatenate([tau, np.ones(J.shape[0] - P)])
        ev = np.linalg.eigvals(D[:, None] * J)
        worst = max(worst, float(np.max(np.abs(ev.imag) / (np.abs(ev) + 1e-30))))
    return worst


def V_scaled(S, c, e, s, gamma, kappa, lam, unscaled_cost=False):
    """S9's quantity for the reply c_x * (landing table): a_x / c_x in the cost term.
    unscaled_cost=True keeps a_x there (the control: it must then fail)."""
    A = S['K'].T @ (S['a'] * e)
    feed = (c[:, None] * S['K']).T @ S['a']
    W = 0.5 * np.sum(s * A ** 2 / feed)
    cost = np.sum(S['a'] / (1.0 if unscaled_cost else c) * (e + gamma * np.log1p(-e / gamma)))
    H = np.sum((lam * S['area'] / kappa) ** 2 / (2 * feed) * (s / (1 - s) + s + 2 * np.log1p(-s)))
    return W + cost - H


def main():
    rng = np.random.default_rng(11)
    gamma, kappa, lam = 6.0, 2.0, 0.3
    print("1. eigenvalues of the matrix of slopes at a lit resting state, 2000 choices of paces each")
    for n in (3, 4):
        S = setup(n, 'two')
        P = S['P']
        tables = [("the landing table itself (the trunk)", S['K']),
                  ("the Shadow's table (even over the stretch)", setup(n, 'band_even')['K']),
                  ("the landing table with one place's row doubled", S['K'] * np.where(np.arange(P) == 1, 2.0, 1.0)[:, None]),
                  ("a random table", rng.random((P, n)) + 0.05)]
        for name, L in tables:
            x, residual, J = rest_and_slopes(S, L, gamma, kappa, lam)
            lit = float(np.min(x[:P])) > 1e-3 and float(np.min(x[P:])) > 1e-3
            w = worst_imaginary(J, P, rng)
            print(f"   n={n}  reply shared out by {name}: lit resting state {lit} (residual {residual:.1e}); "
                  f"largest imaginary part / size = {w:.2e}")
    print("2. the landing table with every place's row multiplied by its own positive number")
    rng2 = np.random.default_rng(12)
    worst, control, count = 0.0, 0.0, 0
    for n in (3, 4, 6):
        S = setup(n, 'two')
        P = S['P']
        for trial in range(60):
            c = 10 ** rng2.uniform(-1, 1, P)
            L = c[:, None] * S['K']
            g, k, l = rng2.uniform(0.5, 6), rng2.uniform(0.2, 3), rng2.uniform(0.2, 3)
            e = rng2.uniform(0.01, 0.99, P) * g
            s = rng2.uniform(0.01, 0.95, n)
            rate = field(S, L, e, s, g, k, l, 10 ** rng2.uniform(-2, 2, P))
            h = 1e-6
            slope = np.zeros(P + n)
            for q in range(P + n):
                d = np.zeros(P + n)
                d[q] = h
                slope[q] = (V_scaled(S, c, e + d[:P], s + d[P:], g, k, l) - V_scaled(S, c, e - d[:P], s - d[P:], g, k, l)) / (2 * h)
            prod = slope * rate
            size = np.abs(slope) * np.abs(rate) + 1e-12
            worst = min(worst, float(np.min(prod / size)))
            count += P + n
            wrong = np.zeros(P + n)
            for q in range(P + n):
                d = np.zeros(P + n)
                d[q] = h
                wrong[q] = (V_scaled(S, c, e + d[:P], s + d[P:], g, k, l, True) - V_scaled(S, c, e - d[:P], s - d[P:], g, k, l, True)) / (2 * h)
            control = min(control, float(np.min(wrong * rate / (np.abs(wrong) * np.abs(rate) + 1e-12))))
    print(f"   {count} products of (slope of the quantity) x (rate), smallest relative value {worst:.1e} "
          f"(a value below -1e-6 would be a product of the wrong sign)")
    print(f"   control, with a_x left in the cost term: smallest relative value {control:.2f} (wrong signs occur, so the check can fail)")


if __name__ == '__main__':
    main()

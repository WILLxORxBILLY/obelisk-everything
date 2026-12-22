"""The margin: one number that says how shaky a patch is (tracker #196).

Model: the worked memory example of C-049 (theory/proofs/lean/Obelisk/CoupledMemory.lean),
one hardening patch and one place that answers what comes back, in its general family:

    rho' = k (1 - rho) e - (lam + a(t)) rho          patch: share sent back, 0 <= rho <= 1
    e'   = tau (gam * b / (1 + b) - e),  b = rho e   place: what it sends

with k = 1, lam = 3/4, tau = 1 (the record's values) and gam, the slope of the place's
answer, left free (the record's example has gam = 3). The ONE addition, an agent
construction: an opposing cast enters as an added loss rate a(t) >= 0 on the patch.

Resting states other than silence solve (k gam + lam) rho^2 - k (gam + 1) rho + k = 0, so
they exist exactly when  k (gam - 1)^2 / 4 >= lam   (C-051 item 7's threshold, rearranged).
Define the MARGIN of a lit patch

    m = k (gam - 1)^2 / 4 - lam.

Claims tested here, each of which could fail:
  T1  a sustained attack of intensity a tips the patch for good iff a > m; below m it is
      undone completely once the attack stops, however long it lasted.
  T2  near m = 0: the least sudden drop that tips scales as sqrt(m); the restoring rate
      scales as sqrt(m); the shift per unit of small steady push scales as 1/sqrt(m).
  T3  the least total effort (intensity x time) that tips for good rises with m.
  T4  (hypothesis, not from any record) a place that answers a SHORTFALL from what it has
      come to expect, with the expectation adapting, sends more when attacked, holds the
      patch for a while, and is then outworked; without it the place sends less from the
      first moment.

Usage: python -I margin_test.py        (NumPy and SciPy; writes nothing; about a minute)
"""
import numpy as np
from scipy.integrate import solve_ivp

K, LAM, TAU = 1.0, 0.75, 1.0


def rests(gam, a=0.0):
    """divide and lit resting states (rho, e) under a steady added loss a, or None."""
    lam = LAM + a
    D = K * K * (gam - 1) ** 2 - 4 * K * lam
    if D < 0:
        return None
    out = []
    for sgn in (-1, +1):
        rho = (K * (gam + 1) + sgn * np.sqrt(D)) / (2 * (K * gam + lam))
        out.append((rho, gam - 1 / rho))
    return out  # [divide, lit]


def margin(gam):
    return K * (gam - 1) ** 2 / 4 - LAM


def rhs(t, y, gam, afun, theta, Tx):
    rho, e, x = y
    b = rho * e
    a = afun(t)
    threat = theta * max(0.0, x - b)
    return [K * (1 - rho) * e - (LAM + a) * rho,
            TAU * (gam * b / (1 + b) + threat - e),
            (b - x) / Tx]


def run(gam, afun, T, y0, theta=0.0, Tx=1.0, dense=False, breaks=()):
    """integrate piecewise so that switch times of the attack are hit exactly."""
    ts = [0.0] + sorted(b for b in breaks if 0 < b < T) + [T]
    y = np.array(y0, float); T_all, Y_all = [], []
    for t0, t1 in zip(ts[:-1], ts[1:]):
        te = np.linspace(t0, t1, max(2, int((t1 - t0) * 20))) if dense else None
        s = solve_ivp(rhs, (t0, t1), y, args=(gam, afun, theta, Tx), method='LSODA', rtol=1e-10, atol=1e-12, t_eval=te)
        y = s.y[:, -1]
        if dense:
            T_all.append(s.t); Y_all.append(s.y.T)
    return (np.concatenate(T_all), np.vstack(Y_all)) if dense else y


def ends_lit(gam, y):
    lit = rests(gam)[1]
    return abs(y[0] - lit[0]) < 1e-3 and abs(y[1] - lit[1]) < 1e-3


def lit_start(gam):
    rho, e = rests(gam)[1]
    return [rho, e, rho * e]


def attack_then_release(gam, a, Tatt, Trel=400.0, **kw):
    afun = lambda t: a if t < Tatt else 0.0
    return run(gam, afun, Tatt + Trel, lit_start(gam), breaks=(Tatt,), **kw)


if __name__ == '__main__':
    GAMS = [2.8, 3.0, 3.5, 4.0, 5.0, 6.0]

    print('T1. sustained attack, then release. critical intensity found by bisection against the margin m')
    print('   gam      m      a_crit(T=400)  a_crit/m   | attack at 0.9 m for T = 50, 200, 800: distance from lit after release')
    for g in GAMS:
        m = margin(g); lo, hi = 0.0, 3 * m + 1
        for _ in range(40):
            mid = (lo + hi) / 2
            if ends_lit(g, attack_then_release(g, mid, 400.0)): lo = mid
            else: hi = mid
        lit = rests(g)[1]; d = []
        for Ta in (50.0, 200.0, 800.0):
            y = attack_then_release(g, 0.9 * m, Ta); d.append(np.hypot(y[0] - lit[0], y[1] - lit[1]))
        print(f'   {g:4.1f}  {m:6.4f}   {hi:10.6f}   {hi / m:8.4f}   | {d[0]:.1e} {d[1]:.1e} {d[2]:.1e}')

    print('\nT2. near the fold (gam* = 1 + 2 sqrt(lam/k) = %.6f). columns divided by the predicted power of m should be flat' % (1 + 2 * np.sqrt(LAM / K)))
    print('   gam        m         drop*      drop*/sqrt(m)   rate      rate/sqrt(m)   shift/push   (shift/push)*sqrt(m)')
    for g in (2.74, 2.75, 2.77, 2.80, 2.85, 2.90, 3.00):
        m = margin(g); div, lit = rests(g)
        lo, hi = 0.0, lit[0]
        for _ in range(45):                              # least sudden drop in the patch's share that tips
            mid = (lo + hi) / 2
            y = run(g, lambda t: 0.0, 600.0, [lit[0] - mid, lit[1], lit[0] * lit[1]])
            if ends_lit(g, y): lo = mid
            else: hi = mid
        rho, e = lit; b = rho * e                         # restoring rate: slowest eigenvalue at the lit state
        J = np.array([[-K * e - LAM, K * (1 - rho)], [TAU * g * e / (1 + b) ** 2, TAU * (g * rho / (1 + b) ** 2 - 1)]])
        rate = -np.linalg.eigvals(J).real.max()
        eps = 1e-6 * m; shift = (rests(g, 0.0)[1][0] - rests(g, eps)[1][0]) / eps
        print(f'   {g:5.2f}  {m:9.6f}  {hi:9.6f}  {hi / np.sqrt(m):10.4f}   {rate:9.6f}  {rate / np.sqrt(m):9.4f}   {shift:10.3f}  {shift * np.sqrt(m):10.4f}')

    print('\nT3. least total effort (intensity x time) that tips for good, over intensities a = m x (1.05 .. 100)')
    print('   gam      m      least effort   at a/m    | effort at a/m = 1.05, 2, 10, 100')
    for g in GAMS:
        m = margin(g); eff = []
        for f in (1.05, 1.2, 1.5, 2.0, 3.0, 5.0, 10.0, 30.0, 100.0):
            a = f * m; lo, hi = 0.0, 4000.0
            for _ in range(45):
                mid = (lo + hi) / 2
                if ends_lit(g, attack_then_release(g, a, mid)): lo = mid
                else: hi = mid
            eff.append((a * hi, f))
        best = min(eff); pick = {f: x for x, f in eff}
        print(f'   {g:4.1f}  {m:6.4f}   {best[0]:10.4f}   {best[1]:6.2f}    | {pick[1.05]:8.3f} {pick[2.0]:8.3f} {pick[10.0]:8.3f} {pick[100.0]:8.3f}')

    print('\nT4. hypothesis: a place that answers a shortfall from what it has come to expect (strength theta, expectation adapting over time Tx)')
    g = 3.0; m = margin(g); lit = rests(g)[1]; a = 1.4 * m
    print(f'   gam = 3, m = {m}, sustained attack at 1.4 m from the lit state (the place sends {lit[1]} before the attack)')
    print('   theta   Tx     most the place sends   when     time to tip (share below the unattacked divide)')
    for theta, Tx in ((0.0, 1.0), (2.0, 5.0), (2.0, 20.0), (2.0, 80.0), (6.0, 20.0)):
        t, Y = run(g, lambda t: a, 600.0, lit_start(g), theta=theta, Tx=Tx, dense=True)
        div = rests(g)[0][0]; below = np.where(Y[:, 0] < div)[0]
        tip = t[below[0]] if len(below) else np.inf
        # does the shortfall term upset the lit state when nobody attacks? knock the share down 2 per cent and watch
        y0 = lit_start(g); y0[0] *= 0.98
        t2, Y2 = run(g, lambda t: 0.0, 300.0, y0, theta=theta, Tx=Tx, dense=True)
        dev = Y2[:, 0] - lit[0]; late = np.abs(dev[t2 > 200]).max(); swings = int(((dev[:-1] * dev[1:]) < 0).sum())
        print(f'   {theta:4.1f}  {Tx:5.1f}   {Y[:, 1].max():10.4f}          {t[Y[:, 1].argmax()]:6.2f}   {tip:10.2f}            | unattacked, after a 2% knock: off by {late:.1e} at t > 200, sign changes {swings}')
    print('   survival of a timed attack at 1.4 m (does the patch return to lit after the attack stops?)')
    print('   attack lasts      theta 0      theta 2, Tx 20      theta 2, Tx 80')
    for Ta in (5.0, 10.0, 20.0, 40.0, 80.0, 160.0):
        r = [ends_lit(g, attack_then_release(g, a, Ta, theta=th, Tx=tx)) for th, tx in ((0.0, 1.0), (2.0, 20.0), (2.0, 80.0))]
        print(f'   {Ta:8.0f}          {"lit" if r[0] else "silent":8s}     {"lit" if r[1] else "silent":8s}            {"lit" if r[2] else "silent":8s}')

"""One-patch test of the package's headline claim (tracker #194).

Claim under test (package Part 3, sections 2.3, 2.4, 2.6): an opposing cast, by itself,
with no budget and no directed term, produces a lasting cycle.

The one-patch model, written out here from the package's equations (Part 3 section 2.3,
reactive reading), for constructive activity U, opposing activity V and structure s:

    rho(s) = 0.1 + 0.8 s^2 / (s^2 + 1)
    eps U' = -U + S((rho (a  + w U) - kb (U + V) - th) / Dw)
    eps V' = -V + S((rho (am + w V) - kb (U + V) - th) / Dw)
        s' = k (1 - rho) U - km (1 - rho) V s - s
    S(x) = 1 / (1 + exp(-x))

with the package's values eps 0.05, a 2, w 3, th 1.2, k 6, Dw 0.2. `am` is the opposer's
own return, `km` the erosion gain, `kb` the budget (0 = none).

What this script does that the package's own patch runs do not:
  - checks this rhs against the package's `patch_rhs` at random points;
  - scans am x km on a grid, with no budget and with budget 0.3, from two starts;
  - integrates with an adaptive stiff solver at tight tolerances (the package uses
    forward Euler at a fixed step), to T = 200, and compares the swing in two late
    windows, so that a slowly dying oscillation is not called a cycle;
  - repeats the package's own Euler integration at its step and at a quarter of it
    on the cells called cycles.

Usage: python -I patch_scan.py <path to the pinned obelisk_testbed_v2.py>
No file is written; output goes to stdout. The pinned script is imported, not edited.
"""
import sys, importlib.util
import numpy as np
from scipy.integrate import solve_ivp

EPS, A, W, TH, K, DW = 0.05, 2.0, 3.0, 1.2, 6.0, 0.2


def S(x):
    return 1.0 / (1.0 + np.exp(-np.clip(x, -60, 60)))


def rhs(t, y, am, km, kb):
    U, V, s = y
    rho = 0.1 + 0.8 * s * s / (s * s + 1.0)
    return [(-U + S((rho * (A + W * U) - kb * (U + V) - TH) / DW)) / EPS,
            (-V + S((rho * (am + W * V) - kb * (U + V) - TH) / DW)) / EPS,
            K * (1 - rho) * U - km * (1 - rho) * V * s - s]


def run(am, km, kb, y0, T=200.0):
    te = np.arange(0.5 * T, T, 0.005)
    sol = solve_ivp(rhs, (0, T), y0, args=(am, km, kb), method='LSODA', rtol=1e-9, atol=1e-11, t_eval=te)
    Y = sol.y.T
    h = len(te) // 2
    a1, a2 = np.ptp(Y[:h], 0), np.ptp(Y[h:], 0)     # swing in [0.5T, 0.75T] and in [0.75T, T]
    mean = Y[h:].mean(0)
    period = np.nan
    e = Y[h:, 2] - mean[2]
    z = np.where((e[:-1] < 0) & (e[1:] >= 0))[0]
    if len(z) > 3:
        period = float(np.mean(np.diff(te[h:][z])))
    return mean, a1, a2, period


def classify(mean, a1, a2):
    swing, before = a2.max(), a1.max()
    if swing > 1e-2 and 0.97 < swing / before < 1.03:
        return 'C'                                   # lasting cycle: the swing is not shrinking
    if swing > 1e-3:
        return 'd' if swing < before else '?'        # still dying down at T, or not settled
    U, V, s = mean
    if U < 0.05 and V < 0.05:
        return 'X'                                   # collapse: both casts off
    if V < 0.05:
        return 'L'                                   # opposition off, constructive lock-in
    if U < 0.05:
        return 'O'                                   # only the opposing cast on
    return 'D'                                       # both on and steady: deadlock


def euler(am, km, kb, y0, dt, T=200.0):
    y = np.array(y0, float); n = int(T / dt); keep = []
    for i in range(n):
        if i * dt >= 0.75 * T and i % max(1, int(round(0.005 / dt))) == 0:
            keep.append(y.copy())
        y = y + dt * np.array(rhs(0, y, am, km, kb)); y[2] = max(y[2], 0.0)
    Y = np.array(keep); e = Y[:, 2] - Y[:, 2].mean(); z = np.where((e[:-1] < 0) & (e[1:] >= 0))[0]
    per = float(np.mean(np.diff(z)) * 0.005) if len(z) > 3 else np.nan
    return np.ptp(Y, 0), per


if __name__ == '__main__':
    spec = importlib.util.spec_from_file_location('pkg_v2', sys.argv[1])
    pkg = importlib.util.module_from_spec(spec); spec.loader.exec_module(pkg)

    # 1. is this the package's one-patch model?
    rng = np.random.default_rng(20261112); worst = 0.0
    for _ in range(2000):
        y = rng.uniform([0, 0, 0], [1, 1, 3]); am, km, kb = rng.uniform(0.5, 3), rng.uniform(0, 30), rng.choice([0.0, 0.3])
        mine = np.array(rhs(0, y, am, km, kb))
        theirs = pkg.patch_rhs(y, dict(pkg.R, O1=True, am=am, km=km, kb=kb))
        worst = max(worst, float(np.abs(mine - theirs).max()))
    print(f'1. rhs here against the package\'s patch_rhs, 2000 random points: largest difference {worst:.2e}')

    # 2. the package's own one-patch rows, by its own function (forward Euler, dt 5e-4, T 40)
    print('\n2. the package\'s own patch() on its delivered rows, and on the cone run\'s setting with no budget:')
    for kb, am, km in ((0, 2.0, 2.0), (0, 2.0, 6.0), (0, 1.0, 6.0), (.3, 2.0, 6.0), (.3, 1.4, 6.0), (0, 1.4, 12.0), (0, 1.4, 6.0)):
        o = pkg.patch(dict(pkg.R, O1=True, am=am, km=km, kb=kb))
        print(f'   kb={kb} am={am} km={km}: mean(U,V,s)={o["mean"]} swing={o["amp"]} period={o.get("period")} eig={o["eig"]}')

    # 3. the scan
    AMS = np.round(np.arange(0.8, 2.61, 0.1), 2)
    KMS = [1, 2, 3, 4, 6, 8, 10, 12, 14, 16, 20, 24, 30]
    STARTS = {'package start (0.9, 0.3, 1.5)': (0.9, 0.3, 1.5), 'built, faint opposition (0.9, 0.01, 1.76)': (0.9, 0.01, 1.76)}
    print('\n3. scan. C lasting cycle | D both casts on, steady (deadlock) | L opposition off (lock-in) | X both off (collapse)')
    print('   O only the opposing cast on | d oscillation still dying down at T = 200 | ? not settled')
    cycles = []
    for kb in (0.0, 0.3):
        for name, y0 in STARTS.items():
            print(f'\n   budget kb = {kb}; start: {name}')
            print('   am \\ km ' + ' '.join(f'{k:>3d}' for k in KMS))
            for am in AMS:
                line = []
                for km in KMS:
                    mean, a1, a2, per = run(float(am), float(km), kb, y0)
                    c = classify(mean, a1, a2); line.append(c)
                    if c == 'C':
                        cycles.append((kb, name, float(am), float(km), per, a2, mean))
                print(f'   {am:7.1f} ' + ' '.join(f'{c:>3s}' for c in line), flush=True)

    print(f'\n4. cells called lasting cycles: {len(cycles)}')
    for kb, name, am, km, per, a2, mean in cycles:
        print(f'   kb={kb} am={am} km={km:4.0f} [{name[:13]}] period {per:6.3f}  swing U {a2[0]:.3f} V {a2[1]:.3f} s {a2[2]:.3f}  mean U {mean[0]:.2f} V {mean[1]:.2f} s {mean[2]:.2f}')

    # 5. step-size check with the package's own method (forward Euler) on up to twelve cycle cells without a budget
    nb = [c for c in cycles if c[0] == 0.0 and c[1].startswith('package')]
    pick = nb[:: max(1, len(nb) // 12)][:12]
    print(f'\n5. forward Euler at the package\'s step (5e-4) and at a quarter of it, against the adaptive solver, on {len(pick)} no-budget cycle cells:')
    for kb, name, am, km, per, a2, mean in pick:
        y0 = STARTS[name]
        s1, p1 = euler(am, km, kb, y0, 5e-4); s2, p2 = euler(am, km, kb, y0, 1.25e-4)
        print(f'   am={am} km={km:4.0f}: adaptive period {per:.3f} swing s {a2[2]:.3f} | Euler 5e-4 period {p1:.3f} swing s {s1[2]:.3f} | Euler 1.25e-4 period {p2:.3f} swing s {s2[2]:.3f}')

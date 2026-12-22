"""Follow-up on the cone lattice (tracker #196). Uses the Cone class of pass2_tests.py unchanged.

E2. Even split, 12 cells: how many cells must be wiped (held dark, then released) to bring the whole
    cone down, as the gain rises (so as the level state's margin rises).
E3. Uneven split (p = 0.7, more of each cast goes down, arrivals lean to the high-index end, which
    C-062 calls the rim): is it the low-arrival end or the high-arrival end where an attack does
    lasting damage? (a) cells wiped; (b) cells attacked at a fixed moderate intensity for a fixed time.

Usage: python -I -u pass2b_cone.py <path to pass2_tests.py>
"""
import sys, importlib.util
import numpy as np

spec = importlib.util.spec_from_file_location('p2', sys.argv[1]); p2 = importlib.util.module_from_spec(spec); spec.loader.exec_module(p2)
Cone, LAM = p2.Cone, p2.LAM


def outcome(c, y0, att, Tatt, Trel=1500.0):
    y = c.go(c.go(y0, att, Tatt), np.zeros(c.n), Trel)
    rho = y[c.np_:]
    if np.abs(y - y0).max() < 1e-3: return 'back'
    dark = int((rho < 1e-3).sum())
    return f'all dark' if dark == c.n else f'{dark} dark, rest at {rho[rho >= 1e-3].min():.2f}..{rho.max():.2f}'


if __name__ == '__main__':
    n = 12
    print('E2. even split, 12 cells: cells wiped (intensity 10^4, held 600) then released')
    print('   gain   one-patch gam   margin    fewest wiped cells that bring the cone down   (as a share of the surface)')
    for gain in (6.0, 7.0, 8.0, 10.0, 14.0, 20.0):
        c = Cone(n, 0.5, gain); y0 = c.lit(); m = (gain / 2 - 1) ** 2 / 4 - LAM; need = None
        for s in range(1, n + 1):
            att = np.zeros(n); att[:s] = 1e4
            if outcome(c, y0, att, 600.0) != 'back': need = s; break
        print(f'   {gain:4.0f}     {gain / 2:5.1f}       {m:7.4f}     {need if need else "none: even all 12 come back":>4}                                  {"" if not need else f"{need / n:.2f}"}')
    print('   (with all 12 wiped and gain 20: ' + outcome(Cone(n, 0.5, 20.0), Cone(n, 0.5, 20.0).lit(), np.full(n, 1e4), 600.0) + ')')

    print('\nE3. uneven split p = 0.7, gain 6, 12 cells; cell 0 receives least, cell 11 most')
    c = Cone(n, 0.7, 6.0); y0 = c.lit()
    print('   (a) s cells wiped then released            low-arrival end (cells 0..s-1)        high-arrival end (cells 12-s..11)')
    for s in range(1, 7):
        lo = np.zeros(n); lo[:s] = 1e4; hi = np.zeros(n); hi[n - s:] = 1e4
        print(f'       s = {s}:                              {outcome(c, y0, lo, 600.0):34s}    {outcome(c, y0, hi, 600.0)}')
    print('   (b) s cells attacked at intensity a for 200, then released; "back" means the whole cone returns')
    for a in (0.6, 1.0, 2.0, 5.0):
        for s in (2, 4, 6):
            lo = np.zeros(n); lo[:s] = a; hi = np.zeros(n); hi[n - s:] = a
            print(f'       a = {a:3.1f}, s = {s}:   low-arrival end: {outcome(c, y0, lo, 200.0):34s} high-arrival end: {outcome(c, y0, hi, 200.0)}')
    print('   (c) the same total intensity 6 spread over s cells for 200: where does it do lasting damage?')
    for s in (2, 3, 4, 6, 12):
        lo = np.zeros(n); lo[:s] = 6.0 / s; hi = np.zeros(n); hi[n - s:] = 6.0 / s
        print(f'       s = {s:2d} (a = {6.0 / s:4.2f} each):   low-arrival end: {outcome(c, y0, lo, 200.0):34s} high-arrival end: {outcome(c, y0, hi, 200.0)}')

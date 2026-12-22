"""Third test (tracker #196): does the wedge appear on the cone lattice once support is local?

pass2 found that with sharp casting and no loss on the way every surface cell shares a place with
every other cell, memory is collective, and the weak cells are the ones whose loss matters least.
Here the same lattice (C-058's: places (i, j), j <= i, weight 1 or 1/2, cell k lit by places with
i = k or j = k) gets ONE change, an agent construction: what a place delivers and what it hears are
both attenuated by q^(i - j), the number of cells between its two landing points standing for how
far out it sits (loss on the way growing with departure). Near places then tie neighbouring cells
together and far places hardly matter, so support is local. q = 1 is pass2's lattice.

Normalisation: the count n of pass2 is replaced by N = (1 + q) / (1 - q), the attenuated count of
places an interior cell hears, in both the uptake constant and the return, so that an interior cell
under level sending sees what it saw in pass2.

Questions:
  a. is there a lit state, and can a dark stretch sit beside a lit stretch and stay (a front)?
  b. one cell wiped and released: back, dark alone, or spreading?
  c. with a front in place: the least sustained attack on ONE lit cell that leaves any lasting
     change anywhere (first scored by whether the attacked cell itself ended dark, which missed a
     boundary that had moved; rescored 2026-11-12), near the boundaries against further in.
  d. the share moved by the same small push, edge against interior.
  e. every lit cell attacked alike, front in place: which cells go first as the intensity rises.
  f. the same lattice at higher gain: do holes last?

Usage: python -I -u pass3_local.py      (NumPy and SciPy; writes nothing)
"""
import numpy as np
from scipy.integrate import solve_ivp

LAM = 0.75


class LocalCone:
    def __init__(self, n, q, gam, p=0.5, keff=1.0):
        self.n, self.q, self.gam, self.p = n, q, gam, p
        pl = [(i, j) for i in range(n) for j in range(i + 1)]
        self.I = np.array([i for i, j in pl]); self.J = np.array([j for i, j in pl])
        self.A = np.where(self.I == self.J, 0.5, 1.0)
        self.w = q ** (self.I - self.J).astype(float)
        self.N = (1 + q) / (1 - q)
        self.kap = keff / self.N
        self.np_ = len(pl)

    def rhs(self, t, y, att):
        n, p = self.n, self.p
        e, rho = y[:self.np_], y[self.np_:]
        s = self.A * self.w * e
        L = p * np.bincount(self.I, s, n) + (1 - p) * np.bincount(self.J, s, n)
        back = rho * L
        b = self.w * (p * back[self.I] + (1 - p) * back[self.J]) / self.N
        return np.concatenate([self.gam * b / (1 + b) - e, self.kap * (1 - rho) * L - (LAM + att) * rho])

    def go(self, y, att, T):
        s = solve_ivp(self.rhs, (0, T), y, args=(np.asarray(att, float),), method='LSODA', rtol=1e-9, atol=1e-11)
        return s.y[:, -1]

    def lit(self):
        return self.go(np.concatenate([np.full(self.np_, self.gam), np.full(self.n, 1.0)]), np.zeros(self.n), 3000.0)

    def shares(self, y):
        return y[self.np_:]


def fmt(r):
    return ' '.join('.' if x < 1e-3 else f'{int(round(10 * x))}' if x < 0.95 else '9' for x in r)   # tenths; '.' = dark


if __name__ == '__main__':
    n = 24
    print('a. lit state, and whether a dark stretch beside a lit stretch stays. shares by cell in tenths, "." = dark')
    keep = None
    for q in (0.2, 0.3, 0.5):
        for gam in (8.0, 8.5, 9.0, 9.25, 9.5, 9.75, 10.0, 10.5, 11.0, 12.0):
            c = LocalCone(n, q, gam); y0 = c.lit(); r0 = c.shares(y0)
            if r0.max() < 1e-3:
                print(f'   q {q} gain {gam:4.1f}: no lit state'); continue
            att = np.zeros(n); att[:8] = 1e4
            yf = c.go(c.go(y0, att, 600.0), np.zeros(n), 3000.0); rf = c.shares(yf)
            dark = int((rf < 1e-3).sum())
            what = 'healed: all lit again' if np.abs(yf - y0).max() < 1e-3 else ('spread: all dark' if dark == n else f'FRONT STAYS: {dark} cells dark')
            print(f'   q {q} gain {gam:4.1f}: lit {fmt(r0)}   after 8 end cells wiped and released: {fmt(rf)}   {what}')
            if 'FRONT' in what and keep is None: keep = (q, gam, y0, yf)
    if keep is None:
        print('   no setting tried holds a front; parts b to e not run'); raise SystemExit
    q, gam, y0, yf = keep
    c = LocalCone(n, q, gam); r0, rf = c.shares(y0), c.shares(yf)
    edge = int(np.where(rf >= 1e-3)[0].min())
    print(f'\n   using q {q}, gain {gam}. front state: {fmt(rf)}   first lit cell (the edge): {edge}')

    print('\nb. one cell wiped (held 600) and released, from the fully lit state')
    for k in (0, 5, 12, 18, 23):
        att = np.zeros(n); att[k] = 1e4
        y = c.go(c.go(y0, att, 600.0), np.zeros(n), 3000.0); r = c.shares(y)
        print(f'   cell {k:2d}: {fmt(r)}   {"back" if np.abs(y - y0).max() < 1e-3 else str(int((r < 1e-3).sum())) + " dark"}')
    print('   a block of s neighbouring cells in the middle wiped and released:')
    for s in (1, 2, 3, 4, 6):
        att = np.zeros(n); att[10:10 + s] = 1e4
        y = c.go(c.go(y0, att, 600.0), np.zeros(n), 3000.0); r = c.shares(y)
        print(f'   s = {s}: {fmt(r)}   {"back" if np.abs(y - y0).max() < 1e-3 else str(int((r < 1e-3).sum())) + " dark"}')

    print('\nc. with the front in place: least sustained attack on ONE lit cell (held 400, then released) that leaves a LASTING change anywhere')
    print('   (first version of this part asked only whether the attacked cell itself ended below 0.001, and so missed a front that had moved; corrected 2026-11-12)')
    print('   cell   cells in from the edge   share before   least intensity   what the surface looks like after the least lasting attack')
    def lasting(k, a):
        att = np.zeros(n); att[k] = a
        y = c.go(c.go(yf, att, 400.0), np.zeros(n), 2000.0)
        return np.abs(c.shares(y) - rf).max() > 1e-2, c.shares(y)
    for k in (edge, edge + 1, edge + 2, edge + 3, edge + 4, edge + 8, n - 2, n - 1):
        ok, r = lasting(k, 400.0)
        if not ok:
            print(f'   {k:4d}   {k - edge:10d}            {rf[k]:.3f}        none up to 400    {fmt(r)}   (undone)'); continue
        lo, hi, last = 0.0, 400.0, r
        for _ in range(24):
            mid = (lo + hi) / 2; ok, r = lasting(k, mid)
            if ok: hi, last = mid, r
            else: lo = mid
        print(f'   {k:4d}   {k - edge:10d}            {rf[k]:.3f}        {hi:10.4f}        {fmt(last)}')

    print('\nd. share moved on that cell by a small push (0.02, held 400) on it alone, front in place')
    for k in (edge, edge + 1, edge + 2, edge + 4, edge + 8, n - 1):
        att = np.zeros(n); att[k] = 0.02
        y = c.go(yf, att, 400.0)
        print(f'   cell {k:2d} ({k - edge:2d} in from the edge): share {rf[k]:.3f}, moved {rf[k] - c.shares(y)[k]:.5f}')

    print('\ne. every lit cell attacked alike, front in place: which cells go dark first as the intensity rises (held 400, released)')
    for a in (0.02, 0.05, 0.1, 0.15, 0.2, 0.3, 0.5):
        att = np.where(rf >= 1e-3, a, 0.0)
        y = c.go(c.go(yf, att, 400.0), np.zeros(n), 2000.0)
        print(f'   intensity {a:4.2f}: {fmt(c.shares(y))}')

    print('\nf. the same lattice at higher gain (q %.1f): do holes last, and where?' % q)
    for g2 in (9.0, 10.0, 12.0):
        c2 = LocalCone(n, q, g2); z0 = c2.lit(); out = []
        for name, cells in (('end cell', [0]), ('interior cell', [12]), ('2 interior', [11, 12]), ('4 interior', [10, 11, 12, 13]), ('8 interior', list(range(8, 16))), ('8 at the end', list(range(8))), ('16 of 24', list(range(16))), ('22 of 24', list(range(22)))):
            att = np.zeros(n); att[cells] = 1e4
            z = c2.go(c2.go(z0, att, 600.0), np.zeros(n), 3000.0)
            out.append(f'{name}: {"heals" if np.abs(z - z0).max() < 1e-3 else fmt(c2.shares(z))}')
        print(f'   gain {g2:4.1f}: ' + ' | '.join(out))

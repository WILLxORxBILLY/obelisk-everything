"""Second pass on the margin (tracker #196): three limits of the first pass, each tested.

B. One way of writing opposition was tried. Here: four ways, on the one-patch memory example.
A. The allocation rule was only argued. Here: an attacker with a limited budget, several
   independent patches of different margins, and two rules for where it goes.
E. One patch only. Here: the theory's own cone lattice with a store under every surface cell
   (C-058's `coneSys`: flat slice, sharp casting, places (i, j) with j <= i, place weight 1 or
   1/2, cell k lit by places with i = k (share p) or j = k (share 1 - p), each place hearing
   its two cells), attacked on one cell, on sets of cells, and everywhere.

Model throughout: the memory family of C-049 (theory/proofs/lean/Obelisk/CoupledMemory.lean),
patch rho' = k (1 - rho) L - lam rho, place e' = gam b / (1 + b) - e, with k = 1, lam = 3/4.
The opposing cast is an agent construction in every form below. Nothing here is adopted.

Usage: python -I pass2_tests.py      (NumPy and SciPy; writes nothing)
"""
import itertools
import numpy as np
from scipy.integrate import solve_ivp

K, LAM = 1.0, 0.75
GAMS = [2.8, 3.0, 3.5, 4.0, 5.0, 6.0]


def margin(g):
    return K * (g - 1) ** 2 / 4 - LAM


def rests(g):
    D = K * K * (g - 1) ** 2 - 4 * K * LAM
    r = [(K * (g + 1) + s * np.sqrt(D)) / (2 * (K * g + LAM)) for s in (-1, 1)]
    return [(x, g - 1 / x) for x in r]          # [divide, lit]


# ---------------------------------------------------------------- B. four ways of writing opposition
def rhs1(t, y, g, a, enc, kap):
    rho, e = y
    b = rho * e
    L = e
    loss = LAM
    extra = 0.0
    if enc == 'loss':            # opposing cast as an added loss rate on the patch (first pass)
        loss = LAM + a
    elif enc == 'removal':       # a fixed amount taken off per unit time, whatever the patch holds
        extra = -a * rho / (rho + 0.01)   # (eased to nothing as the patch empties, so the share stays non-negative)
    elif enc == 'drown':         # opposition drowns the reply: the place hears b / (1 + a)
        b = b / (1 + a)
    elif enc == 'light':         # an opposing light: it lands as light AND wears at rate kap per unit
        L = e + a
        loss = LAM + kap * a
    return [K * (1 - rho) * L - loss * rho + extra, g * b / (1 + b) - e]


def one(g, a, enc, kap, T, y0):
    s = solve_ivp(rhs1, (0, T), y0, args=(g, a, enc, kap), method='LSODA', rtol=1e-10, atol=1e-12)
    y = s.y[:, -1]
    y[0] = max(y[0], 0.0)
    return y


def survives(g, a, enc, kap, Tatt=400.0, Trel=400.0):
    lit = rests(g)[1]
    y = one(g, a, enc, kap, Tatt, list(lit))
    y = one(g, 0.0, 'loss', 0.0, Trel, list(y))
    return abs(y[0] - lit[0]) < 1e-3 and abs(y[1] - lit[1]) < 1e-3, y


def part_B():
    print('B. four ways of writing opposition. For each: the least sustained intensity that tips the lit patch for good (T = 400),')
    print('   and how far from lit the patch ends after an attack at 0.9 of that intensity is released.')
    encs = [('loss', 0.0, 'added loss on the patch'), ('removal', 0.0, 'fixed removal'), ('drown', 0.0, 'reply drowned'),
            ('light', 0.25, 'opposing light, wear 0.25'), ('light', 1.0, 'opposing light, wear 1'), ('light', 3.0, 'opposing light, wear 3')]
    print('   gam     m     ' + '  '.join(f'{n[:24]:>24s}' for _, _, n in encs))
    table = {}
    for g in GAMS:
        cells = []
        for enc, kap, name in encs:
            if survives(g, 200.0, enc, kap)[0]:
                cells.append('never (to 200)'); table[(g, name)] = np.inf; continue
            lo, hi = 0.0, 200.0
            for _ in range(46):
                mid = (lo + hi) / 2
                if survives(g, mid, enc, kap)[0]: lo = mid
                else: hi = mid
            ok, y = survives(g, 0.9 * hi, enc, kap, Tatt=200.0)
            lit = rests(g)[1]
            cells.append(f'{hi:9.4f} ({np.hypot(y[0] - lit[0], y[1] - lit[1]):.0e})'); table[(g, name)] = hi
        print(f'   {g:4.1f} {margin(g):6.4f}  ' + '  '.join(f'{c:>24s}' for c in cells))
    print('   is the order of the patches by this threshold the same as their order by margin?')
    for _, _, name in encs:
        v = [table[(g, name)] for g in GAMS]
        print(f'      {name:28s} {"yes" if all(x <= y for x, y in zip(v, v[1:])) else "NO"}   threshold / m: ' + ' '.join(f'{x / margin(g):7.3f}' for x, g in zip(v, GAMS)))
    print('   opposing light on a settled patch (gam = 6) at intensity 1: the patch\'s share while attacked, against 0.8440 unattacked')
    for kap in (0.25, 1.0, 3.0):
        y = one(6.0, 1.0, 'light', kap, 400.0, list(rests(6.0)[1]))
        print(f'      wear {kap}: share {y[0]:.4f}, place sends {y[1]:.4f}')


# ---------------------------------------------------------------- A. where a limited budget goes
def part_A():
    print('\nA. five independent patches (gam = 2.8, 3, 3.5, 4, 5; margins 0.06, 0.25, 0.8125, 1.5, 3.25), one attacker, budget = total intensity it can hold at once.')
    print('   Each round it probes every patch still lit with the same small push (0.02 for 20 time units), then commits its whole budget for 300 to one patch, then releases for 300.')
    gs = [2.8, 3.0, 3.5, 4.0, 5.0]
    for rule in ('follows what moved', 'follows what is most built'):
        for budget in (0.5, 1.0, 2.0):
            state = [list(rests(g)[1]) for g in gs]
            lit0 = [rests(g)[1] for g in gs]
            order, spent = [], 0.0
            for rnd in range(6):
                alive = [i for i in range(5) if abs(state[i][0] - lit0[i][0]) < 1e-3]
                if not alive: break
                moved = {}
                for i in alive:
                    y = one(gs[i], 0.02, 'loss', 0.0, 20.0, state[i]); moved[i] = state[i][0] - y[0]
                    state[i] = list(one(gs[i], 0.0, 'loss', 0.0, 300.0, list(y)))       # probe released; it recovers
                pick = max(alive, key=(lambda i: moved[i]) if rule == 'follows what moved' else (lambda i: state[i][0]))
                y = one(gs[pick], budget, 'loss', 0.0, 300.0, state[pick]); spent += budget * 300.0
                state[pick] = list(one(gs[pick], 0.0, 'loss', 0.0, 300.0, list(y)))
                tipped = state[pick][0] < 1e-3
                order.append(f'{gs[pick]}{"" if tipped else " (held)"}')
                if not tipped and rule == 'follows what is most built': break               # it would pick the same patch again
            n = sum(1 for i in range(5) if state[i][0] < 1e-3)
            print(f'   {rule:28s} budget {budget:3.1f}: committed to gam = {", ".join(order):40s} tipped {n} of 5; effort spent {spent:6.0f}')
    print('   the probe\'s displacement, by patch (what "moved" means):')
    for g in gs:
        lit = rests(g)[1]; y = one(g, 0.02, 'loss', 0.0, 20.0, list(lit))
        print(f'      gam {g}: m {margin(g):6.4f}  share moved {lit[0] - y[0]:.5f}  share held {lit[0]:.4f}')


# ---------------------------------------------------------------- E. the cone lattice with a store under every cell
class Cone:
    def __init__(self, n, p, gam, keff=1.0):
        self.n, self.p, self.gam = n, p, gam
        self.places = [(i, j) for i in range(n) for j in range(i + 1)]
        self.A = np.array([0.5 if i == j else 1.0 for i, j in self.places])
        self.I = np.array([i for i, j in self.places]); self.J = np.array([j for i, j in self.places])
        self.sc = 1.0; self.kap = keff / (self.sc * n)        # effective uptake constant sc * n * kappa = keff
        self.np_ = len(self.places)

    def rhs(self, t, y, att):
        n, p = self.n, self.p
        e, rho = y[:self.np_], y[self.np_:]
        L = self.sc * (p * np.bincount(self.I, self.A * e, n) + (1 - p) * np.bincount(self.J, self.A * e, n))
        back = rho * L
        b = (p * back[self.I] + (1 - p) * back[self.J]) / (self.sc * n)
        return np.concatenate([self.gam * b / (1 + b) - e, self.kap * (1 - rho) * L - (LAM + att) * rho])

    def go(self, y, att, T):
        s = solve_ivp(self.rhs, (0, T), y, args=(np.asarray(att, float),), method='LSODA', rtol=1e-9, atol=1e-11)
        return s.y[:, -1]

    def lit(self):
        y = np.concatenate([np.full(self.np_, 2.0 * self.gam), np.full(self.n, 1.0)])
        return self.go(y, np.zeros(self.n), 2000.0)


def part_E():
    print('\nE. the cone lattice (C-058), gain 6 so that at an even split its level state is the memory example with gam = 3 (margin 0.25).')
    for n in (8, 12):
        c = Cone(n, 0.5, 6.0); y0 = c.lit(); rho0 = y0[c.np_:]
        print(f'   n = {n} cells, {c.np_} places, even split. lit state: shares {rho0.min():.4f} to {rho0.max():.4f} (2/3 expected), sendings {y0[:c.np_].min():.4f} to {y0[:c.np_].max():.4f} (3 expected)')
        lo, hi = 0.0, 2.0                                    # attack every cell alike
        for _ in range(30):
            mid = (lo + hi) / 2
            y = c.go(c.go(y0, np.full(n, mid), 600.0), np.zeros(n), 600.0)
            if np.abs(y - y0).max() < 1e-3: lo = mid
            else: hi = mid
        print(f'      every cell attacked alike: least intensity that tips the cone for good {hi:.4f} (one-patch margin 0.25)')
        res = []
        for k in range(n):                                   # one cell only, as hard as can be
            att = np.zeros(n); att[k] = 1e4
            y1 = c.go(y0, att, 600.0); y2 = c.go(y1, np.zeros(n), 800.0)
            res.append((y1[c.np_ + k], np.abs(y2 - y0).max()))
        print(f'      one cell wiped (intensity 10^4, held 600) then released: its share while held {max(r[0] for r in res):.1e}; largest distance from lit after release, over all {n} choices of cell: {max(r[1] for r in res):.1e}')
        print('      a set of cells wiped then released: does the whole cone come back?')
        rng = np.random.default_rng(7)
        for s in range(1, n + 1):
            outs = []
            for name, cells in (('first', list(range(s))), ('last', list(range(n - s, n))), ('spread', list(np.round(np.linspace(0, n - 1, s)).astype(int))), ('random', list(rng.choice(n, s, replace=False)))):
                att = np.zeros(n); att[cells] = 1e4
                y2 = c.go(c.go(y0, att, 600.0), np.zeros(n), 1500.0)
                back = np.abs(y2 - y0).max() < 1e-3
                dark = int((y2[c.np_:] < 1e-3).sum())
                outs.append(f'{name}: {"back" if back else f"lost, {dark} dark"}')
            print(f'         {s:2d} of {n}: ' + ' | '.join(outs))
    print('   uneven split (more of each cast goes down): the lit state is not level. n = 12, gain 6.')
    for p in (0.55, 0.6, 0.7):
        c = Cone(12, p, 6.0); y0 = c.lit(); rho0 = y0[c.np_:]
        if rho0.max() < 1e-3:
            print(f'      p = {p}: no lit state from a loud start'); continue
        e0 = y0[:c.np_]; L = c.sc * (p * np.bincount(c.I, c.A * e0, 12) + (1 - p) * np.bincount(c.J, c.A * e0, 12))
        lo, hi = 0.0, 2.0
        for _ in range(30):
            mid = (lo + hi) / 2
            y = c.go(c.go(y0, np.full(12, mid), 600.0), np.zeros(12), 600.0)
            if np.abs(y - y0).max() < 1e-3: lo = mid
            else: hi = mid
        y = c.go(y0, np.full(12, 0.9 * hi), 600.0); drop = (rho0 - y[c.np_:]) / rho0
        print(f'      p = {p}: shares by cell {np.round(rho0, 3).tolist()}')
        print(f'               arrivals by cell {np.round(L, 2).tolist()}')
        print(f'               every cell attacked alike: tips for good at {hi:.4f}; under 0.9 of that, share lost by cell (fraction) {np.round(drop, 2).tolist()}')
        sus = []
        for k in range(12):
            att = np.zeros(12); att[k] = 0.02
            yk = c.go(y0, att, 400.0); sus.append((rho0[k] - yk[c.np_ + k]) / 0.02)
        print(f'               share moved per unit of a small push on that cell alone {np.round(sus, 3).tolist()}')


if __name__ == '__main__':
    part_B(); part_A(); part_E()

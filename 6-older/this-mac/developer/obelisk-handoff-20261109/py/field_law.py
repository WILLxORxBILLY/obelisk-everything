"""The rebuilt law: activation fields over fixed cells, over moments (FIELD-SIMULATION-PLAN.md).

Agent-written 2026-11-09. Standard library only (Python 3.9).

Space: one level of reality as a ring of N fixed cells round the compass; cell j at 15 degrees * j for
N = 24; loop order is decreasing j. Moments s are an integer index (name left blank). Every update at
s + 1 reads states at s from cells at distance 0 or 1, so influence moves at most one cell per moment.
The order holds A's imprint plus every deposit and only gains; cell i reads it retarded:
Q_read(i, s) = Q_A + sum_j C_j(s - d(i, j)), C_j cumulative deposits of cell j.

Rulings of Billy, 2026-11-09 18:08 CST (notes/reconciliation-20261107/DECISIONS.md), carried here (agent-written):
- Ruling 3: theta and the load G may differ by cell. Each takes a scalar (every cell the same, as before), a list of 4
  [v_E, v_S, v_I, v_O] spread over the four quadrants (E outer, S input, I inner, O output: the loop E -> S -> I -> O,
  UNIFIED-MODEL P1), or a list of n, one per cell (per_cell below). A scalar gives the law of before, firing for firing.
- Ruling 2 (in part): a trigger may name the species it enters, (moment, cell, amplitude, X) with X in ("M", "K");
  the three-part form enters M, as before.
"""
import cmath
import math


def ring_dist(i, j, n):
    d = abs(i - j) % n
    return min(d, n - d)


SECTORS = ("E", "S", "I", "O")        # outer, input, inner, output: the loop's order E -> S -> I -> O


def quadrant_cells(n=24):
    """The four declared quadrants for a ring of n cells (n divisible by 4), as {sector: [cells]}. For n = 24 these are
    QUADRANTS below: outer (E) {21, ..., 2}, input (S) {15, ..., 20}, inner (I) {9, ..., 14}, output (O) {3, ..., 8}.
    In general a quadrant holds q = n / 4 cells and outer starts at cell -(q // 2), so outer is centred on 0 degrees
    (half a cell off when q is even, as declared)."""
    if n % 4:
        raise ValueError("quadrants need n divisible by 4, got %d" % n)
    q = n // 4
    start = -(q // 2)
    names = ("E", "O", "I", "S")      # increasing cell index: outer, output, inner, input
    return {nm: [(start + k * q + j) % n for j in range(q)] for k, nm in enumerate(names)}


def per_cell(v, n, name="value"):
    """Ruling 3 (Billy, 2026-11-09 18:08 CST): a cell constant as a list of n floats. A scalar is every cell's value; a
    list or tuple of 4 is [v_E, v_S, v_I, v_O], spread over quadrant_cells(n); a list or tuple of n is one per cell.
    (With n = 4 a list of 4 is read as one per cell, which is the same thing.)"""
    if isinstance(v, (int, float)):
        return [float(v)] * n
    v = [float(x) for x in v]
    if len(v) == n:
        return v
    if len(v) == 4:
        out = [None] * n
        for nm, val in zip(SECTORS, v):
            for c in quadrant_cells(n)[nm]:
                out[c] = val
        return out
    raise ValueError("%s: give a scalar, 4 values [E, S, I, O] or %d values, got %d" % (name, n, len(v)))


def trigger_parts(trigger):
    """(moment, cell, amplitude, species) of a trigger; the three-part form enters M (Ruling 2, 18:08 CST)."""
    if not trigger:
        return None, None, 0.0, None
    if len(trigger) == 3:
        return trigger[0], trigger[1], trigger[2], "M"
    s, i, amp, X = trigger
    if X not in ("M", "K"):
        raise ValueError("trigger species must be 'M' or 'K', got %r" % (X,))
    return s, i, amp, X


class Order:
    """The order's content: per-cell, per-moment deposits; read retarded (R8). Cumulative sums C_j(t) are
    kept per closed moment so a read costs O(N)."""

    def __init__(self, n, Q_A=1.0, tags=("all",)):
        self.n = n
        self.Q_A = Q_A
        self.dep = {t: [] for t in tags}          # dep[tag][s][j]
        self.cum = {t: [] for t in tags}          # cum[tag][s][j] = sum of dep[tag][0..s][j]

    def add_moment(self):
        for t in self.dep:
            self.dep[t].append([0.0] * self.n)

    def deposit(self, s, j, w, tag):
        self.dep[tag][s][j] += w
        if tag != "all" and "all" in self.dep:
            self.dep["all"][s][j] += w

    def close_moment(self, s):
        for t in self.dep:
            prev = self.cum[t][s - 1] if s > 0 else [0.0] * self.n
            self.cum[t].append([prev[j] + self.dep[t][s][j] for j in range(self.n)])

    def total(self, tag="all"):
        return self.Q_A + sum(sum(row) for row in self.dep[tag])

    def read(self, i, s, tag="all", with_imprint=True):
        """What cell i has read of the order by moment s: deposits from cell j emitted at moments
        s' <= s - d(i, j)."""
        tot = self.Q_A if with_imprint else 0.0
        cum = self.cum[tag]
        for j in range(self.n):
            last = min(s - ring_dist(i, j, self.n), len(cum) - 1)
            if last >= 0:
                tot += cum[last][j]
        return tot


class ThresholdField:
    """Family C: two species (M movement, K counter) of threshold cells with refractoriness and fatigue."""

    def __init__(self, n=24, chi=0.5, load=0.0, theta=0.9, refractory=3, tau_F=100.0, phi=0.15,
                 kappa_E=0.05, kappa_K=0.5, Q_A=1.0, trigger=(10, 0, 2.0)):
        self.n = n
        self.wf, self.wb = 1.0 * (1 + chi), 1.0 * (1 - chi)
        self.G, self.theta, self.R, self.tau_F, self.phi = load, theta, refractory, tau_F, phi
        self.G_c, self.theta_c = per_cell(load, n, "load"), per_cell(theta, n, "theta")     # Ruling 3: per cell
        trigger_parts(trigger)                                                             # checks the species
        self.kE, self.kK = kappa_E, kappa_K
        self.trigger = trigger
        self.order = Order(n, Q_A, tags=("all", "M", "K"))
        self.a = {"M": [0] * n, "K": [0] * n}
        self.ref = {"M": [0] * n, "K": [0] * n}
        self.F = {"M": [0.0] * n, "K": [0.0] * n}
        self.s = 0
        self.history = {"M": [], "K": []}
        self.read_prev = {"all": [Q_A] * n, "M": [0.0] * n}
        self.order.add_moment()
        self.order.close_moment(0)
        for X in ("M", "K"):
            self.history[X].append(list(self.a[X]))

    def step(self):
        n, s = self.n, self.s
        # what each cell has newly read of the order by moment s (retarded)
        read_all = [self.order.read(i, s, "all") for i in range(n)]
        read_M = [self.order.read(i, s, "M", with_imprint=False) for i in range(n)]
        new_all = [read_all[i] - self.read_prev["all"][i] for i in range(n)]
        new_M = [read_M[i] - self.read_prev["M"][i] for i in range(n)]
        self.read_prev = {"all": read_all, "M": read_M}
        nxt = {}
        for X in ("M", "K"):
            a, ref, F = self.a[X], self.ref[X], self.F[X]
            na, nref, nF = [0] * n, [0] * n, [0.0] * n
            ts, tj, tw, tX = trigger_parts(self.trigger)
            for i in range(n):
                u = self.wf * a[(i + 1) % n] + self.wb * a[(i - 1) % n] + self.G_c[i]
                if X == "M":
                    u += self.kE * new_all[i]
                else:
                    u += self.kK * new_M[i]
                if self.trigger and X == tX and s == ts and i == tj:
                    u += tw
                if ref[i] == 0 and u >= self.theta_c[i] + F[i]:
                    na[i] = 1
                    nref[i] = self.R
                else:
                    nref[i] = max(0, ref[i] - 1)
                nF[i] = F[i] * (1 - 1 / self.tau_F) + self.phi * a[i]
            nxt[X] = (na, nref, nF)
        self.order.add_moment()
        for X in ("M", "K"):
            self.a[X], self.ref[X], self.F[X] = nxt[X]
            for i in range(n):
                if self.a[X][i]:
                    self.order.deposit(s + 1, i, 1.0, X)
            self.history[X].append(list(self.a[X]))
        self.order.close_moment(s + 1)
        self.s += 1


class DiracRing:
    """Family P: 1+1 Dirac quantum walk on the ring with scalar self-coupling and a gauge flux equal to the
    order's total over kappa (Chern-Simons premise). Coin and shift as in wave-pass/code/W1/walk.py."""

    def __init__(self, n=24, theta0=0.2, g=2.0, kappa=1.0, Q_A=1.0, start=10, spinor=(2 ** -0.5, 2 ** -0.5)):
        self.n, self.theta0, self.g, self.kappa = n, theta0, g, kappa
        self.order = Order(n, Q_A, tags=("all",))
        self.R = [0j] * n
        self.L = [0j] * n
        self.start = start
        self.spinor = spinor
        self.s = 0
        self.history = []
        self.order.add_moment()
        self.order.close_moment(0)
        self.history.append([0.0] * n)

    def density(self):
        return [abs(r) ** 2 + abs(l) ** 2 for r, l in zip(self.R, self.L)]

    def step(self):
        n, s = self.n, self.s
        if s == self.start:
            self.R[0], self.L[0] = complex(self.spinor[0]), complex(self.spinor[1])
        Phi = self.order.total("all") / self.kappa
        a = Phi / n
        th = [self.theta0 - self.g * 2 * (self.R[x].conjugate() * self.L[x]).real for x in range(n)]
        Rc, Lc = [0j] * n, [0j] * n
        for x in range(n):
            c, si = math.cos(th[x]), math.sin(th[x])
            r, l = self.R[x], self.L[x]
            Rc[x] = c * r - 1j * si * l
            Lc[x] = -1j * si * r + c * l
        ep, em = cmath.exp(1j * a), cmath.exp(-1j * a)
        Rn, Ln = [0j] * n, [0j] * n
        for x in range(n):
            Rn[(x + 1) % n] = Rc[x] * ep
            Ln[(x - 1) % n] = Lc[x] * em
        self.R, self.L = Rn, Ln
        self.order.add_moment()
        dens = self.density()
        for x in range(n):
            if dens[x] > 0:
                self.order.deposit(s + 1, x, dens[x], "all")      # mean-field deposits, 1 unit per moment
        self.order.close_moment(s + 1)
        self.history.append(dens)
        self.s += 1


QUADRANTS = {
    "outer": [21, 22, 23, 0, 1, 2],
    "output": [3, 4, 5, 6, 7, 8],
    "inner": [9, 10, 11, 12, 13, 14],
    "input": [15, 16, 17, 18, 19, 20],
}

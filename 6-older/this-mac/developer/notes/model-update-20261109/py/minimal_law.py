"""Reference implementation of the minimal law in notes/model-update-20261109/MINIMAL-LAW.md.

Agent-written 2026-11-09. Standard library only (Python 3.9). It exists to show the law is well defined, to
check its invariants, and to run the declared simulation check; it is not fitted to anything.

Space: metric coordinates (D, X, Z), c = 1, round cross-section, A at the origin. Reality is D >= 0 with
lean rho > D. A cell is a timelike worldline in reality; its moments are its proper time tau.

The law, per cell K (MINIMAL-LAW.md section 2, revision 1):
  acceleration = P_u [ m_K x / sigma^2                                  hold its place: upkeep m (C-036)
                     + kappa_E a_K s_K E_K                               the order's pull (R8), retarded
                     + beta a_K sin(phi(Pi_K) - theta_K) e_theta          turn to its picture (T5; R3)
                     - gamma a_K e_theta ]                                loop drive (P1; a rival sets 0)
  deposits:   rate r a_K, landing at the setpoint s*(x) (R9), emitted from x (R2(b); stigmergy)
  pictures:   dPi_K = kappa_P pi_K pi_J (Pi_J,ret - Pi_K) dtau, only if windows overlap (R7; R9; R3)
  activation: given from outside (C2), or, in the computed rival, salience that decays to a baseline a0 and
              rises by eta for each deposit the cell newly reads (its emission becomes upstream of the cell)
  exit:       a cell that reaches the cone leaves reality; its content is registered (C-036; R8(b))
P_u F = F + <F, u> u keeps the acceleration orthogonal to the velocity, so <u, u> = -1 is preserved.
"""
import cmath
import math


def mink(p, q):
    return -p[0] * q[0] + p[1] * q[1] + p[2] * q[2]


def lean(x):
    return math.hypot(x[1], x[2])


def upstream(e, q, tol=1e-12):
    """e is upstream of q (e <= q in the downstream order)."""
    return q[0] - e[0] >= math.hypot(q[1] - e[1], q[2] - e[2]) - tol


def in_reality(x):
    return x[0] >= 0 and lean(x) > x[0]


def setpoint(x):
    d, r = x[0], lean(x)
    lam = (d + r) / 2
    return (lam, lam * x[1] / r, lam * x[2] / r)


def window(x):
    return math.acos(max(-1.0, min(1.0, x[0] / lean(x))))


def angle_between(a, b):
    d = (a - b) % (2 * math.pi)
    return min(d, 2 * math.pi - d)


class Deposit:
    __slots__ = ("emit", "at", "sector", "w", "who", "theta")

    def __init__(self, emit, at, sector, w, who, theta):
        self.emit, self.at, self.sector, self.w, self.who, self.theta = emit, at, sector, w, who, theta


class Cell:
    def __init__(self, name, sigma, t, theta, activation=1.0, stance=0.0, persuadability=0.0,
                 rate=0.0, picture=None, n_sec=8, maintenance=1.0):
        ch, sh = math.cosh(t), math.sinh(t)
        self.name = name
        self.x = [sigma * sh, sigma * ch * math.cos(theta), sigma * ch * math.sin(theta)]
        self.u = [ch, sh * math.cos(theta), sh * math.sin(theta)]      # tangent to its level: holding
        self.given = activation if callable(activation) else None
        self.a_val = None if callable(activation) else float(activation)
        self.m = maintenance
        self.s = stance
        self.pi = persuadability
        self.rate = rate
        self.pic = list(picture) if picture else [0.0] * n_sec
        self.tau = 0.0
        self.owed = 0.0
        self.alive = True
        self.history = [(tuple(self.x), math.atan2(self.x[2], self.x[1]), window(self.x), tuple(self.pic))]
        self.read = set()          # deposits whose emission is upstream of this cell (R8: read exactly)
        self.read_total = 0.0
        self.seen = set()          # deposits witnessed (rival only)
        self.ptr = {}              # persuasion: index of the latest upstream history entry of each other cell

    def a(self):
        return self.given(self.tau) if self.given is not None else self.a_val

    def theta(self):
        return math.atan2(self.x[2], self.x[1])


class World:
    SIGMA_EXIT = 1e-4          # numerical stand-in for reaching the cone (the law: exit on reaching it)
    MAX_RAPIDITY_STEP = 0.02   # substeps keep the change of rapidity per substep below this

    def __init__(self, cells, Q_A=1.0, kappa_E=0.0, beta=0.0, gamma=0.0, kappa_P=0.0, witnessing=False,
                 n_sec=8, w_exit=1.0, salience=None, events=None):
        self.cells = cells
        self.Q_A = Q_A
        self.kappa_E, self.beta, self.gamma, self.kappa_P = kappa_E, beta, gamma, kappa_P
        self.witnessing = witnessing
        self.n_sec = n_sec
        self.w_exit = w_exit
        self.salience = salience   # None (activation given) or dict(a0=..., tau_a=..., eta=...)
        self.events = sorted(events or [], key=lambda e: e[0])   # (D, cell name, activation value)
        self.deposits = []
        self.D = min(c.x[0] for c in cells) if cells else 0.0

    # ---------------------------------------------------------- the order
    def order_total(self):
        return self.Q_A + sum(d.w for d in self.deposits)

    def order_arrangement(self):
        out = [0.0] * self.n_sec
        for d in self.deposits:
            out[d.sector] += d.w
        return out

    def sector(self, theta):
        return int(((theta % (2 * math.pi)) / (2 * math.pi)) * self.n_sec) % self.n_sec

    # ---------------------------------------------------------- what a cell feels
    def accel(self, c, x, u):
        sig2 = mink(x, x)
        a = c.a()
        F = [c.m * x[i] / sig2 for i in range(3)]                        # hold its place
        r = lean(x)
        th = math.atan2(x[2], x[1])
        if self.kappa_E and c.s and a:
            E = (self.Q_A + c.read_total) / (2 * math.pi * r)
            F[1] += self.kappa_E * a * c.s * E * x[1] / r
            F[2] += self.kappa_E * a * c.s * E * x[2] / r
        e_th = (0.0, -math.sin(th), math.cos(th))
        tang = 0.0
        if self.beta and a:
            z = sum(p * cmath.exp(1j * 2 * math.pi * (k + 0.5) / self.n_sec) for k, p in enumerate(c.pic))
            if abs(z) > 1e-12:
                tang += self.beta * a * math.sin(cmath.phase(z) - th)
        tang -= self.gamma * a
        for i in range(3):
            F[i] += tang * e_th[i]
        fu = mink(F, u)
        return [F[i] + fu * u[i] for i in range(3)]                      # orthogonal to u

    def _rk4(self, c, x0, u0, dtau):
        def f(x, u):
            return u, self.accel(c, x, u)
        k1x, k1u = f(x0, u0)
        k2x, k2u = f([x0[i] + dtau / 2 * k1x[i] for i in range(3)], [u0[i] + dtau / 2 * k1u[i] for i in range(3)])
        k3x, k3u = f([x0[i] + dtau / 2 * k2x[i] for i in range(3)], [u0[i] + dtau / 2 * k2u[i] for i in range(3)])
        k4x, k4u = f([x0[i] + dtau * k3x[i] for i in range(3)], [u0[i] + dtau * k3u[i] for i in range(3)])
        x1 = [x0[i] + dtau / 6 * (k1x[i] + 2 * k2x[i] + 2 * k3x[i] + k4x[i]) for i in range(3)]
        u1 = [u0[i] + dtau / 6 * (k1u[i] + 2 * k2u[i] + 2 * k3u[i] + k4u[i]) for i in range(3)]
        n = math.sqrt(-mink(u1, u1))
        return x1, [v / n for v in u1]

    # ---------------------------------------------------------- one step of coordinate depth dD
    def _read_new(self, c):
        """Deposits newly upstream of c: added to what c reads of the order's total (R8). Returns their weight,
        counting only other cells' deposits."""
        new_w = 0.0
        for idx, d in enumerate(self.deposits):
            if idx in c.read or not upstream(d.emit, c.x):
                continue
            c.read.add(idx)
            c.read_total += d.w
            if d.who != c.name:
                new_w += d.w
        return new_w

    def step(self, dD):
        while self.events and self.events[0][0] <= self.D:
            _, name, val = self.events.pop(0)
            for c in self.cells:
                if c.name == name and c.given is None:
                    c.a_val = val
        new_deposits = []
        for c in self.cells:
            if not c.alive:
                continue
            newly = self._read_new(c)
            last_in_reality = tuple(c.x)
            remaining = dD
            step_tau = 0.0
            exited = False
            while remaining > 1e-15:
                A = self.accel(c, c.x, c.u)
                amag = math.sqrt(max(0.0, mink(A, A)))
                dd = remaining
                if amag > 0:
                    dd = min(remaining, self.MAX_RAPIDITY_STEP * c.u[0] / amag)
                dtau = dd / c.u[0]
                c.x, c.u = self._rk4(c, c.x, c.u, dtau)
                c.tau += dtau
                step_tau += dtau
                remaining -= dd
                if not in_reality(c.x) or mink(c.x, c.x) < self.SIGMA_EXIT ** 2:
                    exited = True
                    break
                last_in_reality = tuple(c.x)
            if exited:                                                   # exit (C-036)
                c.alive = False
                th = math.atan2(c.x[2], c.x[1])
                new_deposits.append(Deposit(last_in_reality, tuple(c.x), self.sector(th), self.w_exit, c.name, th))
                continue
            if self.salience and c.given is None:                        # computed salience (C2 rival)
                s = self.salience
                c.a_val = s["a0"] + (c.a_val - s["a0"]) * math.exp(-step_tau / s["tau_a"])
                c.a_val = min(1.0, c.a_val + s["eta"] * newly)
            c.owed += c.rate * c.a() * step_tau                         # deposits at the setpoint (R9)
            while c.owed >= 1.0:
                c.owed -= 1.0
                th = c.theta()
                new_deposits.append(Deposit(tuple(c.x), setpoint(c.x), self.sector(th), 1.0, c.name, th))
        # pictures: persuasion from other cells' retarded states (R7, R9 window overlap, R3)
        updates = []
        for c in self.cells:
            if not c.alive:
                continue
            dtau = dD / c.u[0]
            dpic = [0.0] * self.n_sec
            if self.kappa_P and c.pi:
                th_c, al_c = c.theta(), window(c.x)
                for j in self.cells:
                    if j is c or not j.pi:
                        continue
                    i = c.ptr.get(j.name, -1)
                    while i + 1 < len(j.history) and upstream(j.history[i + 1][0], c.x):
                        i += 1
                    c.ptr[j.name] = i
                    if i < 0:
                        continue
                    h = j.history[i]
                    if angle_between(h[1], th_c) >= h[2] + al_c:
                        continue
                    for k in range(self.n_sec):
                        dpic[k] += self.kappa_P * c.pi * j.pi * (h[3][k] - c.pic[k]) * dtau
            if self.witnessing:
                for idx, d in enumerate(self.deposits):
                    if idx in c.seen or not upstream(d.emit, c.x):
                        continue
                    if angle_between(d.theta, c.theta()) < window(c.x):
                        dpic[d.sector] += d.w
                        c.seen.add(idx)
            updates.append((c, dpic))
        for c, dpic in updates:
            c.pic = [c.pic[k] + dpic[k] for k in range(self.n_sec)]
            c.history.append((tuple(c.x), c.theta(), window(c.x), tuple(c.pic)))
        self.deposits.extend(new_deposits)
        self.D += dD

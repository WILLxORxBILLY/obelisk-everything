"""Part 3: activity-gated persuadability, and a meld cluster that travels. Agent-written 2026-11-09 for
TRAVELLING-MELD.md. The class is standard library only; the exact small-ring chain needs numpy and scipy
(/Users/wrm/Developer/boyd-jeff/.venv/bin/python -B).

The gated law (one species, no order term, no fatigue, no separate refractoriness; the gate does that work):
  state per cell   a_i in {0, 1} (lit)   and a gate phase c_i in {0 rest, 1..h open, h+1..h+q closed}
  persuadability   pi_i = pi_r at rest, pi_o while open, pi_c while closed
  conductance      g_ij = pi_i pi_j   (times v_diff when a_i != a_j, if the voltage-match gate is switched on)
  uptake           u_i = g_i,i+1 wf a_i+1 + g_i,i-1 wb a_i-1 + pi_i e_i        (e_i: an outside event's amplitude)
  margin           m_i = u_i + G - theta
  activity         a_i(s+1) = 1 with probability sigma(beta m_i(s)); at zero noise, iff m_i(s) > 0
  gate             rest -> open(1) iff the cell is lit at s+1 and its uptake at s was positive (it fired on uptake);
                   open and closed phases count up by one each moment; after phase h+q the cell is at rest again.
Loop order is decreasing index: cell i is driven by cell i+1 with wf = wS + wK and by cell i-1 with wb = wS - wK.
"""
import math
import random


def sigma(z):
    return 1 / (1 + math.exp(-z)) if z >= 0 else math.exp(z) / (1 + math.exp(z))


class GatedMeld:

    def __init__(self, n=24, wS=1.0, wK=0.5, theta=0.9, G=0.5, beta=None, h=3, q=4, pi_r=0.4, pi_o=1.0, pi_c=0.0,
                 v_diff=1.0, static_pi=None, dead=(), seed=0):
        self.n, self.wf, self.wb, self.theta, self.G, self.beta = n, wS + wK, wS - wK, theta, G, beta
        self.h, self.q, self.pi_r, self.pi_o, self.pi_c, self.v_diff = h, q, pi_r, pi_o, pi_c, v_diff
        self.static_pi, self.dead = static_pi, set(dead)
        self.rng = random.Random(seed)
        self.a = [0] * n
        self.c = [0] * n
        self.s = 0
        self.history = [(list(self.a), list(self.c))]
        self.uptake = []

    # ---------------------------------------------------------------- the pieces
    def pi(self):
        if self.static_pi is not None:
            return list(self.static_pi)
        out = []
        for i, c in enumerate(self.c):
            if i in self.dead:
                out.append(0.0)
            else:
                out.append(self.pi_r if c == 0 else (self.pi_o if c <= self.h else self.pi_c))
        return out

    def conductance(self, p, i, j):
        g = p[i] * p[j]
        return g * (self.v_diff if self.a[i] != self.a[j] else 1.0)

    def margins(self, events=None):
        n, a, p = self.n, self.a, self.pi()
        us, ms = [], []
        for i in range(n):
            up, dn = (i + 1) % n, (i - 1) % n
            u = self.conductance(p, i, up) * self.wf * a[up] + self.conductance(p, i, dn) * self.wb * a[dn]
            u += p[i] * (events or {}).get(i, 0.0)
            us.append(u)
            ms.append(u + self.G - self.theta)
        return us, ms

    def fire_probabilities(self, events=None):
        us, ms = self.margins(events)
        if self.beta is None:
            return us, [1.0 if m > 0 else 0.0 for m in ms]
        return us, [sigma(self.beta * m) for m in ms]

    def next_gate(self, c, lit_next, u):
        if self.static_pi is not None:
            return 0
        if c == 0:
            return 1 if (lit_next and u > 0) else 0
        return c + 1 if c < self.h + self.q else 0

    def step(self, events=None):
        us, ps = self.fire_probabilities(events)
        na = [1 if self.rng.random() < p else 0 for p in ps]
        self.c = [self.next_gate(self.c[i], na[i], us[i]) for i in range(self.n)]
        self.a = na
        self.uptake.append(sum(us))
        self.s += 1
        self.history.append((list(self.a), list(self.c)))

    def seed_block(self, cells):
        """Light and open the given cells (an outside event that lands on several neighbouring cells at once)."""
        for i in cells:
            self.a[i % self.n], self.c[i % self.n] = 1, 1
        self.history[-1] = (list(self.a), list(self.c))

    # ---------------------------------------------------------------- read-outs
    def lit(self):
        return [i for i in range(self.n) if self.a[i]]

    def open_cells(self):
        return [i for i in range(self.n) if 1 <= self.c[i] <= self.h]

    def closed_cells(self):
        return [i for i in range(self.n) if self.c[i] > self.h]


def conditions(wS=1.0, wK=0.5, theta=0.9, G=0.5, h=3, q=4, pi_r=0.4, pi_o=1.0, pi_c=0.0, n=24, v_diff=1.0):
    """The inequalities of theorem G3, as margins (each must be > 0)."""
    wf, wb = wS + wK, wS - wK
    return {
        "F  front lights the resting cell ahead": pi_o * pi_r * v_diff * wf + G - theta,
        "H1 a block cell with its upstream neighbour lit stays lit": pi_o * pi_o * wf + G - theta,
        "H2 a block cell with only its downstream neighbour lit stays lit": pi_o * pi_o * wb + G - theta,
        "C  a closed cell stays dark whatever its neighbours do": theta - G - pi_c * pi_o * (wf + wb),
        "Q  a resting cell with dark neighbours stays dark": theta - G,
        "N  a resting cell lit by noise lights no one": theta - G - pi_r * pi_r * v_diff * wf,
        "D  no block runs backward: a lit open cell does not light the resting cell upstream of it":
            theta - G - pi_o * pi_r * v_diff * wb,
        "W  there is a closed wake (q >= 1)": float(q) - 0.5,
        "R  the ring is long enough to come round (h + q < n)": float(n - h - q) - 0.5,
    }


def expected_block(front, s_since_full, h, q, n):
    """Lit/open cells and closed cells of the travelling block when its front is at `front`."""
    lit = [(front + k) % n for k in range(h)]
    closed = [(front + h + k) % n for k in range(q)]
    return lit, closed


def run_block(m, moments):
    """Run and return, per moment, (front index or None, lit set == open set == h cells behind the front?)."""
    out = []
    for _ in range(moments):
        m.step()
        op = m.open_cells()
        out.append((sorted(m.lit()), sorted(op), sorted(m.closed_cells())))
    return out


# ------------------------------------------------------------------------------------------ exact small-ring chain
def build_chain(n, h, q, **kw):
    """The full Markov chain of the gated law on a small ring, as a scipy sparse matrix P[x, y], and the shift.
    A cell's value is a * (h + q + 1) + c; a state is the base-B number of the cell values, B = 2 (h + q + 1)."""
    import numpy as np
    from scipy import sparse
    m = GatedMeld(n=n, h=h, q=q, **kw)
    L = h + q + 1
    B = 2 * L
    size = B ** n
    rows, cols, vals = [], [], []
    powers = [B ** i for i in range(n)]
    for x in range(size):
        digits = [(x // powers[i]) % B for i in range(n)]
        m.a = [d // L for d in digits]
        m.c = [d % L for d in digits]
        us, ps = m.fire_probabilities()
        outcomes = [(0, 1.0)]
        for i in range(n):
            nxt = []
            for y, pr in outcomes:
                for lit in (0, 1):
                    w = ps[i] if lit else 1 - ps[i]
                    if w > 0:
                        nxt.append((y + (lit * L + m.next_gate(m.c[i], lit, us[i])) * powers[i], pr * w))
            outcomes = nxt
        for y, pr in outcomes:
            rows.append(x)
            cols.append(y)
            vals.append(pr)
    P = sparse.csr_matrix((vals, (rows, cols)), shape=(size, size))
    # the shift that carries a pattern one cell in loop order: (S x)_i = x_(i+1)
    shift = np.empty(size, dtype=np.int64)
    for x in range(size):
        digits = [(x // powers[i]) % B for i in range(n)]
        shift[x] = sum(digits[(i + 1) % n] * powers[i] for i in range(n))
    return P, shift, B, L


def encode_state(a, c, L, B):
    return sum((a[i] * L + c[i]) * B ** i for i in range(len(a)))

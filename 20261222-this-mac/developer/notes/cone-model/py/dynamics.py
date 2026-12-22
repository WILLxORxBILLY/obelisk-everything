"""The law of motion of the cone model (PROOF-DYNAMICS.md). Agent-written 2026-11-08 on Billy's order:
"if there is no rule of motion then you should absolutely figure out what the rules of motion are and what the dynamics are".
Standard library only. Every number here is a declared parameter; nothing is fitted.

Three layers, one law:
  1. Activation (the collective network): excitable cells J with activation a_J and recovery v_J,
     tau_J a_J' = -a_J + phi(sum_K W_JK a_K + u_J(t) - g v_J - theta),   tau_v v_J' = a_J - v_J.
     W = S + K: S symmetric (Hopfield part: cohesion, the cells' attractors), K the loop drive (E->S->I->O->E).
  2. Probability (where facts are): a discrete-moment, non-reversible Markov chain on cells of a grid inside A's cone,
     nearest-neighbour moves only; Metropolis rates kappa*min(1, exp(-dU)) (gradient part) plus a loop push gamma (solenoidal part).
     Its clock runs on activation: a moment lasts ds = (k0 + k1 * activation) dt.
  3. Height (presupposition) is not moved by the law; it is read off the record's rests-on relation (the ratchet).
"""
import cmath
import math

# ---------------------------------------------------------------- the compass and the loop
ORDER = ('E', 'S', 'I', 'O')                    # loop order: outer -> input -> inner -> output -> outer
U = {'E': 1 + 0j, 'O': 1j, 'I': -1 + 0j, 'S': -1j}  # compass arrows as complex numbers (x + i z)


def lean(p):
    """Lean of a share vector p (dict over E, S, I, O): x + i z = (p_E - p_I) + i (p_O - p_S)."""
    return sum(p[k] * U[k] for k in ORDER)


def loop_generator(kf, kb, n=4):
    """Rate matrix G[i][j] (rate j -> i) of content moving along a ring of n parts: forward kf, backward kb."""
    G = [[0.0] * n for _ in range(n)]
    for j in range(n):
        G[(j + 1) % n][j] += kf
        G[(j - 1) % n][j] += kb
        G[j][j] -= kf + kb
    return G


def evolve(p, G, t, dt=1e-4):
    """Integrate dp/dt = G p (forward Euler, small step)."""
    n = len(p)
    for _ in range(int(round(t / dt))):
        p = [p[i] + dt * sum(G[i][j] * p[j] for j in range(n)) for i in range(n)]
    return p


def ring_eigenvalues(kf, kb, n):
    """Closed form: the Fourier modes of the ring are its eigenvectors; mode m has
    lambda_m = kf (e^{-2 pi i m/n} - 1) + kb (e^{2 pi i m/n} - 1). On n = 4 mode 1 is the lean itself."""
    return [kf * (cmath.exp(-2j * math.pi * m / n) - 1) + kb * (cmath.exp(2j * math.pi * m / n) - 1) for m in range(n)]


def coherence(kf, kb, n):
    """Radians of rotation per e-fold of decay of the slowest rotating mode, |Im lambda_1| / |Re lambda_1|."""
    l1 = ring_eigenvalues(kf, kb, n)[1]
    return abs(l1.imag) / abs(l1.real)


def coherence_bound(kf, kb, n):
    """Barato & Seifert (2017) bound for a uniform ring, attained there: cot(pi/n) tanh(A / 2n), A = n ln(kf/kb)."""
    A = n * math.log(kf / kb)
    return (1 / math.tan(math.pi / n)) * math.tanh(A / (2 * n))


# ---------------------------------------------------------------- the grid inside the cone
class Grid:
    """Cells inside A's cone. Level j = 0..L at depth D = 2j/L (y = 1 - D); ring r = 0..jM with drawn lean rho = r/(LM),
    so rho <= c D with c = 1/2 holds by construction; sector k = 0..N-1 at angle 2 pi k / N.
    A is the state (0, 0, 0). States outside the cone do not exist."""

    def __init__(self, L=3, N=8, M=1):
        self.L, self.N, self.M = L, N, M
        st = [(0, 0, 0)]
        for j in range(1, L + 1):
            st.append((j, 0, 0))
            for r in range(1, j * M + 1):
                for k in range(N):
                    st.append((j, r, k))
        self.states = st
        self.idx = {s: i for i, s in enumerate(st)}
        self.n = len(st)

    def coords(self, s):
        """(lean x, y, lean z) in drawn units."""
        j, r, k = s
        th = 2 * math.pi * k / self.N
        rho = r / (self.L * self.M)
        return (rho * math.cos(th), 1 - 2 * j / self.L, rho * math.sin(th))

    def moves(self, s):
        """Nearest-neighbour moves: ('R', t) ring in/out, ('L', t) one sector in loop order (decreasing angle),
        ('B', t) one sector against it, ('V', t) one level up or down where the cone allows."""
        j, r, k = s
        N, L, M = self.N, self.L, self.M
        out = []
        if j == 0:
            return [('V', (1, 0, 0))]
        if r == 0:
            out += [('R', (j, 1, kk)) for kk in range(N)]
        else:
            out.append(('R', (j, r - 1, k) if r > 1 else (j, 0, 0)))
            if r < j * M:
                out.append(('R', (j, r + 1, k)))
            out.append(('L', (j, r, (k - 1) % N)))
            out.append(('B', (j, r, (k + 1) % N)))
        if j - 1 >= 0 and r <= (j - 1) * M:
            out.append(('V', (j - 1, r, k) if (r > 0 and j - 1 > 0) else ((j - 1, 0, 0) if j - 1 > 0 else (0, 0, 0))))
        if j + 1 <= L:
            out.append(('V', (j + 1, r, k) if r > 0 else (j + 1, 0, 0)))
        return out


def grid_generator(grid, Ufun, gamma=0.0, kappa=1.0, kv=1.0):
    """Q[i][j] = rate i -> j. Gradient part kappa min(1, exp(-(U(t)-U(s)))) (Metropolis: reversible w.r.t. e^{-U},
    never above kappa, so speed is bounded in operational time too);
    loop push gamma * r on the move one sector in loop order (breaks detailed balance)."""
    n = grid.n
    Q = [[0.0] * n for _ in range(n)]
    for s in grid.states:
        i = grid.idx[s]
        for typ, t in grid.moves(s):
            j = grid.idx[t]
            w = kappa * min(1.0, math.exp(-(Ufun(t) - Ufun(s))))
            if typ == 'R' and s[1] == 0:
                w /= grid.N
            if typ == 'V':
                w *= kv
            if typ == 'L':
                w += gamma * s[1]
            Q[i][j] += w
    for i in range(n):
        Q[i][i] = -sum(Q[i][j] for j in range(n) if j != i)
    return Q


def step_matrix(Q, frac=0.9):
    """Discrete moment P = I + dt Q with dt = frac / (largest exit rate), so P is stochastic."""
    n = len(Q)
    dt = frac / max(-Q[i][i] for i in range(n))
    return [[(1.0 if i == j else 0.0) + dt * Q[i][j] for j in range(n)] for i in range(n)], dt


def push(p, P):
    n = len(p)
    return [sum(p[i] * P[i][j] for i in range(n)) for j in range(n)]


def stationary(P, iters=20000):
    n = len(P)
    p = [1.0 / n] * n
    for _ in range(iters):
        p = push(p, P)
    return p


def current_in_loop_order(grid, pi, Q):
    """Net stationary probability current one sector in loop order, summed over all rings >= 1."""
    cur = 0.0
    for s in grid.states:
        if s[1] >= 1:
            i = grid.idx[s]
            j = grid.idx[(s[0], s[1], (s[2] - 1) % grid.N)]
            cur += pi[i] * Q[i][j] - pi[j] * Q[j][i]
    return cur


# ---------------------------------------------------------------- the activation network (the collective)
CELLS = ('E', 'S', 'I', 'O', 'C')                       # C: the countermovement, at the outer-input link
ANGLE = {'E': 0.0, 'S': 270.0, 'I': 180.0, 'O': 90.0, 'C': 315.0}


def sigmoid(x):
    return 1.0 / (1.0 + math.exp(-x))


def weights(wf=9.0, ws=4.0, wc=12.0, wi=6.0, loop=True):
    """W[(j, k)] = weight from cell k to cell j.
    S (symmetric): self-cohesion ws.  K (loop drive): wf from each part to the next in loop order.
    Countermovement: excited by output (wc), inhibits output (wi) and inner (wi/2), presses on input (wc/3).
    loop=False replaces the loop drive by its symmetric average (same total weight, no direction)."""
    w = {(j, k): 0.0 for j in CELLS for k in CELLS}
    for j in CELLS:
        w[(j, j)] = ws
    for a, b in zip(ORDER, ORDER[1:] + ORDER[:1]):
        if loop:
            w[(b, a)] += wf
        else:
            w[(b, a)] += wf / 2
            w[(a, b)] += wf / 2
    w[('C', 'O')] = wc
    w[('O', 'C')] = -wi
    w[('I', 'C')] = -wi / 2
    w[('S', 'C')] = wc / 3
    return w


TAU = {'E': 2.0, 'S': 0.5, 'I': 1.0, 'O': 4.0, 'C': 3.0}   # weeks; declared


def run_activation(T, shocks, w=None, dt=0.02, theta=5.0, g=8.0, tauv=5.0, tau=None, adapt=True):
    """shocks: list of (cell, start, duration, height). Returns list of (t, a dict, v dict)."""
    w = w or weights()
    tau = tau or TAU
    a = {j: 0.0 for j in CELLS}
    v = {j: 0.0 for j in CELLS}
    out = []
    for n in range(int(round(T / dt))):
        t = n * dt
        u = {j: 0.0 for j in CELLS}
        for c, t0, d, h in shocks:
            if t0 <= t < t0 + d:
                u[c] += h
        gg = g if adapt else 0.0
        na = {j: a[j] + dt * (-a[j] + sigmoid(sum(w[(j, k)] * a[k] for k in CELLS) + u[j] - gg * v[j] - theta)) / tau[j]
              for j in CELLS}
        for j in CELLS:
            v[j] += dt * (a[j] - v[j]) / tauv
            a[j] = na[j]
        out.append((t, dict(a), dict(v)))
    return out


def peak_times(run):
    return {j: max(run, key=lambda r: r[1][j])[0] for j in CELLS}


def peak_heights(run):
    return {j: max(r[1][j] for r in run) for j in CELLS}


def energy(w, a, theta=5.0, u=None):
    """Hopfield / Cohen-Grossberg energy for the rate network without recovery (valid when W is symmetric):
    E = -1/2 sum W_jk a_j a_k - sum (u_j - theta) a_j + sum int_0^{a_j} sigmoid^{-1}(x) dx."""
    u = u or {j: 0.0 for j in CELLS}
    e = -0.5 * sum(w[(j, k)] * a[j] * a[k] for j in CELLS for k in CELLS)
    e -= sum((u[j] - theta) * a[j] for j in CELLS)
    for j in CELLS:
        x = min(max(a[j], 1e-12), 1 - 1e-12)
        e += x * math.log(x) + (1 - x) * math.log(1 - x)   # integral of logit
    return e


def centroid_turn(run, cells=('E', 'S', 'I', 'O'), floor=0.05):
    """Total signed angle (degrees) the activation centroid travels on the compass (negative = loop order)."""
    prev = None
    total = 0.0
    for t, a, v in run:
        m = sum(a[j] for j in cells)
        if m < floor:
            continue
        z = sum(a[j] * cmath.exp(1j * math.radians(ANGLE[j])) for j in cells)
        ang = cmath.phase(z)
        if prev is not None:
            total += (ang - prev + math.pi) % (2 * math.pi) - math.pi
        prev = ang
    return math.degrees(total)


# ---------------------------------------------------------------- fact clouds driven by activation
def sparse_rates(grid, Ufun, gamma=0.0, kappa=1.0, kv=1.0):
    """[(i, j, rate)] for i -> j, the same law as grid_generator, kept sparse."""
    out = []
    for s in grid.states:
        i = grid.idx[s]
        for typ, t in grid.moves(s):
            w = kappa * min(1.0, math.exp(-(Ufun(t) - Ufun(s))))
            if typ == 'R' and s[1] == 0:
                w /= grid.N
            if typ == 'V':
                w *= kv
            if typ == 'L':
                w += gamma * s[1]
            out.append((i, grid.idx[t], w))
    return out


def advance(p, rates, ds):
    """Advance a cloud by operational time ds, in sub-moments small enough that P = I + h Q stays stochastic."""
    n = len(p)
    exit_ = [0.0] * n
    for i, j, w in rates:
        exit_[i] += w
    h_max = 0.9 / max(exit_)
    m = max(1, int(math.ceil(ds / h_max)))
    h = ds / m
    for _ in range(m):
        q = p[:]
        for i, j, w in rates:
            f = h * w * p[i]
            q[i] -= f
            q[j] += f
        p = q
    return p


def fact_potential(grid, anchor, y_target, pulls, alpha=6.0, uy=8.0, s=0.18):
    """U for one fact. anchor: its own reference lean (complex, drawn units) -- Friedkin-Johnsen anchoring;
    y_target: its presupposition height (read from the record, not moved by the law);
    pulls: [(direction angle deg, strength)] from active cells; a cell's reference at the fact's depth is
    0.8 of the reach there in the cell's direction."""
    def Ufun(st):
        x, y, z = grid.coords(st)
        l = complex(x, z)
        D = 1 - y_target
        u = alpha * abs(l - anchor) ** 2 + uy * (y - y_target) ** 2
        for ang, b in pulls:
            w = 0.8 * 0.5 * D * cmath.exp(1j * math.radians(ang))
            u -= b * math.exp(-abs(l - w) ** 2 / (2 * s * s))
        return u
    return Ufun


def mean_lean(grid, p):
    return sum(p[i] * complex(grid.coords(s)[0], grid.coords(s)[2]) for i, s in enumerate(grid.states))


def total_variation(p, q):
    return 0.5 * sum(abs(a - b) for a, b in zip(p, q))


# ---------------------------------------------------------------- the background term (PROOF-DYNAMICS section 13)
def background(b, T, cells=CELLS):
    """A background drive b added to every cell's input for the whole run: the state the world is already in
    (economic shock, disrupted routine, anxiety, availability). Returned as shock tuples for run_activation."""
    return [(c, 0.0, T, b) for c in cells]


def response_profile(b, T=120, t_trigger=30.0, height=8.0, dt=0.05, tol=0.05):
    """Resting level, peak, weeks to return within `tol` of the no-trigger path, and total extra activity,
    for one outer event at background b. Activity = sum over the four movement cells."""
    base_runs = run_activation(T, background(b, T), dt=dt)
    trig_runs = run_activation(T, background(b, T) + [('E', t_trigger, 4.0, height)], dt=dt)
    tot = lambda r: [sum(x[1][j] for j in ORDER) for x in r]
    base, trig = tot(base_runs), tot(trig_runs)
    dev = [abs(a - c) for a, c in zip(trig, base)]
    last = max([i for i, x in enumerate(dev) if x > tol], default=0)
    return {'rest': base[-1], 'peak': max(trig), 'recovery_weeks': last * dt - t_trigger,
            'extra': sum(max(0.0, a - c) for a, c in zip(trig, base)) * dt}


def run_with_tension(events, T, eta=0.9, tau_tension=52.0, load=0.0, height=8.0, dt=0.05, w=None):
    """The law with a slow tension variable (PROOF-DYNAMICS section 13; after Berestycki, Nadal & Rodriguez 2015).
    tension' = -tension / tau_tension + load(t), jumping by eta at each outer event; it enters every cell as background b.
    events: outer-event times (weeks). load: constant or a function of t (the world's outside load, e.g. a pandemic shock).
    Returns list of (t, movement activity, tension)."""
    w = w or weights()
    a = {j: 0.0 for j in CELLS}
    v = {j: 0.0 for j in CELLS}
    ten = 0.0
    out = []
    for n in range(int(round(T / dt))):
        t = n * dt
        for te in events:
            if te <= t < te + dt:
                ten += eta
        ld = load(t) if callable(load) else load
        ten += dt * (-ten / tau_tension + ld)
        u = {j: ten for j in CELLS}
        for te in events:
            if te <= t < te + 4.0:
                u['E'] += height
        na = {j: a[j] + dt * (-a[j] + sigmoid(sum(w[(j, k)] * a[k] for k in CELLS) + u[j] - 8.0 * v[j] - 5.0)) / TAU[j]
              for j in CELLS}
        for j in CELLS:
            v[j] += dt * (a[j] - v[j]) / 5.0
            a[j] = na[j]
        out.append((t, sum(a[j] for j in ORDER), ten))
    return out


def mean_activity(run, t0, t1):
    s = [x[1] for x in run if t0 <= x[0] < t1]
    return sum(s) / len(s)

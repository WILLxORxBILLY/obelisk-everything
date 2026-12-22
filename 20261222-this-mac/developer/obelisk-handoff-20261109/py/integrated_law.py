"""The integrated law: the noisy field law with persuadability gating every channel of uptake.
Agent-written 2026-11-09 for LAW-AS-NETWORK.md §2. Standard library only.

pi_i(s) in [0, 1] is cell i's persuadability. It enters in two places:
  - the exchange between neighbours (the Hopfield part and the chiral part alike) passes through a mutual,
    gap-junction-like conductance g_ij = gate(pi_i, pi_j), symmetric, with gate <= min(pi_i, pi_j) and gate(1,1) = 1
    (default: the product, both sides' channels open independently);
  - every other input that reaches the cell (what it newly reads of the order, outside events) is scaled by pi_i.
The background load G is not gated: a drive common to every cell carries no signal (W2: L.1 = 0).
With pi = 1 everywhere and symmetric_poles=False this is StochasticThresholdField exactly (with symmetric poles the
movement also answers the counter, which StochasticThresholdField does not). Refractoriness, fatigue and the order are unchanged;
by default every firing registers in the order (register_unpersuadable=True), since the order records what happens.

Billy's rulings of 2026-11-09 18:08 CST (notes/reconciliation-20261107/DECISIONS.md), carried here (agent-written):
- Ruling 1, two timescales. The wave state, the refractory counts and the order step only on moments of uptake, as
  before. Fatigue and the resting gates also relax per calendar window: calendar_relax() below, which
  clock_gate.GatedClock calls once per window when its calendar_relax=True (the default). The relaxation inside a
  moment (tau_F, lam) is unchanged, and a field stepped moment by moment without the clock has no calendar relaxation.
  (Agent's reading, not ruled: the calendar relaxation is added to the per-moment one, not put in its place.)
- Ruling 2, two symmetric poles. A trigger (moment, cell, amplitude, X) and an outside event, extra[(moment, cell, X)]
  -> amplitude, may enter either species; the old forms, (moment, cell, amplitude) and extra[(moment, cell)], enter M.
  The movement answers newly read counter content with gain kappa_MK (kappa_MK * n_K, as the counter answers movement
  content with kappa_K * n_M). symmetric_poles=True (the default) sets kappa_MK = kappa_K unless given;
  symmetric_poles=False sets it to 0, the law of before.
- Ruling 3, cells may differ. theta, the load and pi_law["pi0"] take a scalar, 4 quadrant values [E, S, I, O] or n values
  (field_law.per_cell).
- Ruling 4, longer-range links. couplings = [(d, w_forward, w_backward), ...]: cell i takes w_forward from i + d and
  w_backward from i - d, through the gate between the two cells. The default [(1, w_f, w_b)] is the ring of before.
  With any d > 1 activation can move d cells per moment, so the one-cell-per-moment cone of exchange holds only at the
  default; the order is still read at one cell per moment.
With every default (scalars, nearest neighbours) and symmetric_poles=False the law is the one of before, firing for
firing; calendar_relax=False in the clock gives the clock of before.
"""
import math

from clock_gate import LAM_CAL, TAU_F_CAL
from field_law import per_cell, trigger_parts
from field_law_stochastic import StochasticThresholdField


def product_gate(p, q):
    return p * q


class IntegratedField(StochasticThresholdField):

    def __init__(self, *args, pi=None, gate=product_gate, register_unpersuadable=True, pi_law=None,
                 symmetric_poles=True, kappa_MK=None, couplings=None, **kw):
        super().__init__(*args, **kw)
        n = self.n
        self.pi_fn = pi if callable(pi) else (lambda s, _p=(pi or [1.0] * self.n): _p)
        self.pi_law = pi_law                         # endogenous persuadability: dict(pi0, alpha, gamma, lam, kappa_pi)
        if pi_law:
            self.pi0_c = per_cell(pi_law["pi0"], n, "pi0")    # Ruling 3: the resting gate may differ by cell
            self.pi = list(self.pi0_c)
            self.pi_hist = []                        # pi as used at each moment's decisions
        self.gate = gate
        self.register_unpersuadable = register_unpersuadable
        self.uptake_log = []                         # persuasive exchange current received, summed, per moment
        self.extra = {}                              # outside events, gated by pi: (moment, cell) -> amplitude into M;
                                                     # (moment, cell, X) -> amplitude into species X (Ruling 2)
        # Ruling 2: the movement answers newly read counter content, as the counter answers movement content
        self.symmetric_poles = symmetric_poles
        self.kMK = float(kappa_MK) if kappa_MK is not None else (self.kK if symmetric_poles else 0.0)
        self.read_prev["K"] = [0.0] * n
        self.new_K = [0.0] * n                       # newly read counter content at the moment being decided
        # Ruling 4: links of any range; the default is the nearest-neighbour ring
        if couplings is None:
            couplings = [(1, self.wf, self.wb)]
        self.couplings = []
        for d, wf, wb in couplings:
            d = int(d)
            if not 1 <= d <= n // 2:
                raise ValueError("coupling offset must be in 1..%d, got %d" % (n // 2, d))
            self.couplings.append((d, float(wf), float(wb)))
        self.offsets = sorted({d for d, wf, wb in self.couplings if wf or wb})   # links that excite (both sides lit
                                                                                 # count, as on the ring of before)
        self.calendar_log = []                       # (moment, windows) of every calendar relaxation (Ruling 1)

    def conductances(self, s):
        p = self.pi if self.pi_law else self.pi_fn(s)
        n = self.n
        return p, [self.gate(p[i], p[(i + 1) % n]) for i in range(n)]      # g between i and i+1

    def exchange(self, i, a, p, g):
        """The exchange current into cell i from the activity a of one species: for each link (d, w_f, w_b), the gated
        w_f a(i + d) + w_b a(i - d). g holds the nearest-neighbour gates (g[j] between j and j + 1); longer links are
        gated by the same gate between their two cells (Ruling 4)."""
        n = self.n
        u = 0.0
        for d, wf, wb in self.couplings:
            if d == 1:
                g_up, g_dn = g[i], g[(i - 1) % n]                          # links to i+1 and to i-1
            else:
                g_up, g_dn = self.gate(p[i], p[(i + d) % n]), self.gate(p[(i - d) % n], p[i])
            u += g_up * wf * a[(i + d) % n] + g_dn * wb * a[(i - d) % n]
        return u

    def drive(self, X, i, new_all, new_M, s):
        """Everything except exchange and load that reaches species X at cell i; the margin scales it by pi_i.
        M: kappa_E n_all + kappa_MK n_K + events into M. K: kappa_K n_M + events into K."""
        if X == "M":
            ext = self.kE * new_all[i]
            if self.kMK:
                ext += self.kMK * self.new_K[i]
        else:
            ext = self.kK * new_M[i]
        if self.trigger:                                                   # added one by one, in the order of before
            ts, tj, tw, tX = trigger_parts(self.trigger)
            if X == tX and s == ts and i == tj:
                ext += tw
        if X == "M":
            ext += self.extra.get((s, i), 0.0)
        v = self.extra.get((s, i, X))
        if v:
            ext += v
        return ext

    def margin(self, X, i, a, new_all, new_M, s, p, g):
        """The margin of species X at cell i, given the activity a of that species at moment s."""
        return (self.exchange(i, a, p, g) + self.G_c[i] + p[i] * self.drive(X, i, new_all, new_M, s)
                - (self.theta_c[i] + self.F[X][i]))

    def excitation(self, i, s, new_all):
        """What excites cell i at moment s: lit neighbours (either species), newly read order content, outside
        events. Everything here is at distance <= 1, or a retarded read, so the cone is kept. Two forms
        (pi_law["excitation"]):
        "multiplicative" (the law, and the default since Billy's order of about 15:56 CST, 2026-11-09, on his premise
            of 2026-11-08 23:49, "it is only through persuasion that they are activated to orient around an updated
            projection of order"): new order content opens the gate only together with persuasion,
            E = (lit + ext) (1 + kappa_pi new_all). A quiet cell with no outside event has E = 0 whatever it reads.
        "additive" (13:56 to 15:56; the record only; pass it explicitly to reproduce the 13:56 and 14:14 checks):
            E = lit + kappa_pi new_all + ext. The read is a broadcast that reaches every cell within 12 moments and
            includes a cell's own deposit at distance 0, so it held quiet cells open all round the ring
            (bridge-20261109/PROOFS-FOR-THEORY.md T1 to T3, verified here: LAW-AS-NETWORK.md §8.7)."""
        lit = self.lit_neighbours(i)
        ext = self.extra.get((s, i), 0.0)
        if self.trigger:
            ts, tj, tw, _ = trigger_parts(self.trigger)
            if s == ts and i == tj:
                ext += tw
        for X in ("M", "K"):                                               # events into either species excite
            v = self.extra.get((s, i, X))
            if v:
                ext += v
        form = self.pi_law.get("excitation", "multiplicative")
        if form == "multiplicative":
            return (lit + ext) * (1 + self.pi_law["kappa_pi"] * new_all[i])
        if form == "additive":
            return lit + self.pi_law["kappa_pi"] * new_all[i] + ext
        raise ValueError(form)

    def lit_neighbours(self, i):
        """Lit units (either species) among the cells that exchange with cell i: over every link with a nonzero weight,
        both sides. A subclass with another link structure (cone_3d_law.ConeField) overrides this."""
        n = self.n
        return sum(self.a[X][(i + sg * d) % n] for X in ("M", "K") for d in self.offsets for sg in (1, -1))

    def update_pi(self, s, new_all):
        """Two orders of the same three steps (each keeps pi in [0, 1]):
        "close_then_open" (Billy, 14:13; the law, and the default since 15:00): fatigue closes and relaxation pulls the
            resting state toward pi0,
            then present excitation opens the gate from that resting state:
            pi_b = pi exp(-gamma (F_M + F_K));  pi_r = pi_b + lam (pi0 - pi_b);  pi' = pi_r + (1 - exp(-alpha E)) (1 - pi_r).
        "open_then_close" (13:56; the record only; pass it explicitly to reproduce the 13:56 checks):
            pi_a = pi + (1 - exp(-alpha E)) (1 - pi);  pi_b = pi_a exp(-gamma (F_M + F_K));  pi' = pi_b + lam (pi0 - pi_b)."""
        L = self.pi_law
        order = L.get("order", "close_then_open")
        new = []
        for i in range(self.n):
            E = self.excitation(i, s, new_all)
            close = math.exp(-L["gamma"] * (self.F["M"][i] + self.F["K"][i]))
            pi0 = self.pi0_c[i]
            if order == "close_then_open":
                pr = self.pi[i] * close
                pr = pr + L["lam"] * (pi0 - pr)
                new.append(pr + (1 - math.exp(-L["alpha"] * E)) * (1 - pr))
            elif order == "open_then_close":
                pa = self.pi[i] + (1 - math.exp(-L["alpha"] * E)) * (1 - self.pi[i])
                pb = pa * close
                new.append(pb + L["lam"] * (pi0 - pb))
            else:
                raise ValueError(order)
        self.pi = new
        self.pi_hist.append(list(new))

    def step(self):
        n, s = self.n, self.s
        read_all = [self.order.read(i, s, "all") for i in range(n)]
        read_M = [self.order.read(i, s, "M", with_imprint=False) for i in range(n)]
        new_all = [read_all[i] - self.read_prev["all"][i] for i in range(n)]
        new_M = [read_M[i] - self.read_prev["M"][i] for i in range(n)]
        if self.kMK:
            read_K = [self.order.read(i, s, "K", with_imprint=False) for i in range(n)]
            self.new_K = [read_K[i] - self.read_prev["K"][i] for i in range(n)]
        else:
            read_K, self.new_K = self.read_prev["K"], [0.0] * n
        self.read_prev = {"all": read_all, "M": read_M, "K": read_K}
        if self.pi_law:
            self.update_pi(s, new_all)
        p, g = self.conductances(s)
        uptake = 0.0
        nxt = {}
        for X in ("M", "K"):
            a, ref, F = self.a[X], self.ref[X], self.F[X]
            na, nref, nF = [0] * n, [0] * n, [0.0] * n
            for i in range(n):
                uptake += self.exchange(i, a, p, g)
                if ref[i] == 0 and self._fires(self.margin(X, i, a, new_all, new_M, s, p, g)):
                    na[i] = 1
                    nref[i] = self.R
                else:
                    nref[i] = max(0, ref[i] - 1)
                nF[i] = F[i] * (1 - 1 / self.tau_F) + self.phi * a[i]
            nxt[X] = (na, nref, nF)
        self.uptake_log.append(uptake)
        self.order.add_moment()
        for X in ("M", "K"):
            self.a[X], self.ref[X], self.F[X] = nxt[X]
            for i in range(n):
                if self.a[X][i] and (self.register_unpersuadable or p[i] > 0):
                    self.order.deposit(s + 1, i, 1.0, X)
            self.history[X].append(list(self.a[X]))
        self.order.close_moment(s + 1)
        self.s += 1

    def persuasive_uptake(self):
        """Exchange current that would be received now, summed over cells and species (the clock's input)."""
        p, g = self.conductances(self.s)
        return sum(self.exchange(i, self.a[X], p, g) for X in ("M", "K") for i in range(self.n))

    def calendar_relax(self, dt=1, tau_F_cal=TAU_F_CAL, lam_cal=LAM_CAL):
        """Ruling 1 (Billy, 2026-11-09 18:08 CST): fatigue and the resting gates relax with calendar time. Over dt
        calendar windows, F_X[i] <- F_X[i] (1 - 1/tau_F_cal)^dt for both species, and (endogenous persuadability only)
        pi_i <- pi0_i + (1 - lam_cal)^dt (pi_i - pi0_i). Nothing else changes: activity, refractory counts, the order,
        its reads, the moment index and the history step only on moments. GatedClock calls this once per window
        (after the window's moments) when its calendar_relax=True."""
        if dt <= 0:
            return
        keep = (1 - 1 / tau_F_cal) ** dt
        for X in ("M", "K"):
            self.F[X] = [v * keep for v in self.F[X]]
        if self.pi_law:
            stay = (1 - lam_cal) ** dt
            self.pi = [self.pi0_c[i] + stay * (self.pi[i] - self.pi0_c[i]) for i in range(self.n)]
        self.calendar_log.append((self.s, dt))


def binary_channel_mi(p, eta, delta):
    """Exact I(A; Y) in nats for A ~ Bernoulli(p), Y | A ~ Bernoulli(sigma(eta + delta * A))."""
    s = lambda z: 1 / (1 + math.exp(-z))
    q0, q1 = s(eta), s(eta + delta)
    qy = (1 - p) * q0 + p * q1
    h = lambda r: 0.0 if r in (0.0, 1.0) else -(r * math.log(r) + (1 - r) * math.log(1 - r))
    return h(qy) - ((1 - p) * h(q0) + p * h(q1))

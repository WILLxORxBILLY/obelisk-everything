"""Moments of persuasive uptake: the clock that turns calendar windows into moments.
Agent-written 2026-11-09 for LAW-AS-NETWORK.md §3, on Billy's words of 12:52 ("persuasive information uptake / active
firing"). Standard library only.

In calendar window t the clock ticks Delta s_t = min(S_max, N_t) moments of the integrated law, where
    U_t = (persuasive exchange current now) + sum over outside events waiting of pi_cell * amplitude,
and N_t ~ Poisson(k0 + kappa * U_t) ("poisson"), or N_t = floor of an accumulator fed k0 + kappa * U_t per window
("deterministic"). Billy's gate has k0 = 0: with no persuasive uptake nothing ticks and the state is frozen. k0 > 0
gives version 8's P5 clock (ds = (k0 + k1 activation) dt), kept for comparison. Outside events wait until the next
tick and are delivered at the first moment ticked.

Billy's rulings of 2026-11-09 18:08 CST (notes/reconciliation-20261107/DECISIONS.md), carried here (agent-written):
- Ruling 1, two timescales: with calendar_relax=True (the default) the clock calls field.calendar_relax(1, tau_F_cal,
  lam_cal) once in every window, after that window's moments, so fatigue and the resting gates relax with calendar
  time while the wave state and the order still step only on moments. calendar_relax=False is the clock of before (and
  reproduces notes/refutation-20261109's E1 and E5 runs).
- Ruling 2: an outside event may name its species, (cell, amplitude, X) with X in ("M", "K"); (cell, amplitude) enters M.
"""
import math
import random

# Declared clock constants (Billy, 15:00: "Declare default values for the clock constants"). Declared, not fitted.
S_MAX = 6       # at most a quarter turn of the 24-cell ring per calendar window: the first noisy run (B2) read direction
                # from quadrant-coded blocks of 1, 3 and 6 moments (-11, -45, -90 degrees); at 12 moments, half a turn,
                # the reading is about 180 degrees and its sign comes from a quantization residue, not from direction.
                # So a calendar record coded in quadrants can still show which way the loop runs.
KAPPA = 0.25    # moments per unit of persuasive uptake: a lone front (one lit movement unit and its counter, at full
                # gates) gives exchange current 2 (w_f + w_b) = 4, so it ticks one moment per window on average
# Declared calendar relaxation (Ruling 1, 18:08 CST: "tau_F_cal=..., lam_cal=..."). Agent's values, declared, not fitted:
# the same numbers as the declared moment constants tau_F = 100 and the slow lam = 0.05 (UNIFIED-MODEL §5.9), so one
# calendar window of rest does to fatigue and to a resting gate what one quiet moment does. After 400 quiet windows a
# fatigue is (1 - 1/100)^400 = 1.8% of what it was and a gate is within 1e-9 of its baseline; after 40, 67% and 13%.
TAU_F_CAL = 100.0   # calendar windows: fatigue falls by the factor (1 - 1/TAU_F_CAL) per window
LAM_CAL = 0.05      # per calendar window: a gate moves this share of the way back to its baseline pi0


class GatedClock:

    def __init__(self, field, kappa=KAPPA, S_max=S_MAX, mode="poisson", k0=0.0, seed=0, events=None,
                 calendar_relax=True, tau_F_cal=TAU_F_CAL, lam_cal=LAM_CAL):
        self.f, self.kappa, self.S_max, self.mode, self.k0 = field, kappa, S_max, mode, k0
        self.rng = random.Random(seed)
        self.events = events or {}                   # window -> [(cell, amplitude)] or [(cell, amplitude, X)]
        self.pending, self.acc, self.ticks, self.rates = [], 0.0, [], []
        self.calendar_relax, self.tau_F_cal, self.lam_cal = calendar_relax, tau_F_cal, lam_cal

    def poisson(self, lam):
        if lam <= 0:
            return 0
        L, k, p = math.exp(-lam), 0, 1.0
        while True:
            p *= self.rng.random()
            if p <= L:
                return k
            k += 1

    def window(self, t):
        self.pending.extend(self.events.get(t, []))
        p, _ = self.f.conductances(self.f.s)
        U = self.f.persuasive_uptake() + sum(p[e[0]] * e[1] for e in self.pending)
        rate = self.k0 + self.kappa * U
        if self.mode == "poisson":
            N = self.poisson(rate)
        else:
            self.acc += rate
            N = int(math.floor(self.acc))
            self.acc -= N
        N = min(self.S_max, N)
        for k in range(N):
            if k == 0 and self.pending:
                for e in self.pending:
                    c, a = e[0], e[1]
                    X = e[2] if len(e) > 2 else "M"
                    if X not in ("M", "K"):
                        raise ValueError("event species must be 'M' or 'K', got %r" % (X,))
                    key = (self.f.s, c) if X == "M" else (self.f.s, c, X)
                    self.f.extra[key] = self.f.extra.get(key, 0.0) + a
                self.pending = []
            self.f.step()
        if self.calendar_relax and hasattr(self.f, "calendar_relax"):
            self.f.calendar_relax(1, self.tau_F_cal, self.lam_cal)      # Ruling 1: one window of calendar time
        self.ticks.append(N)
        self.rates.append(rate)
        return N


def poisson_mixture_of_powers(lam1, mean):
    """E[lam1 ** N], N ~ Poisson(mean), by summing the series (the uniformization of the calendar-time law)."""
    tot, term = 0j, math.exp(-mean)
    for n in range(400):
        tot += term * lam1 ** n
        term *= mean / (n + 1)
    return tot


# ------------------------------------------------------------------------------ reading calendar windows (UNIFIED §5.8.1)
# Agent-written 2026-11-09 on Billy's order of about 15:56, from the bridge session's CLOCK-ALIASING.md (A1 to A7) and
# PROOFS-FOR-THEORY.md (T6, T9), rebuilt here and checked on this folder's law (test_clock_gate.py CG6 to CG9).

def arc_clock(row):
    """A3: the longest arc of adjacent lit cells in a window's movement counts (a lower bound on the window's moments
    at zero noise when different fronts' arcs do not touch, and equal to them when a front lives through the window)."""
    n = len(row)
    lit = [1 if v > 0 else 0 for v in row]
    if all(lit):
        return n
    best = run = 0
    for k in range(2 * n):
        run = run + 1 if lit[k % n] else 0
        best = max(best, min(run, n))
    return best


def forbidden_firings(Y, ticks, R=3):
    """A5: firings the law forbids given the moments each window held. A cell fires at most ceil(N_t / (R + 1)) times
    in a window of N_t moments, and a cell that fired in window t cannot fire in window t + 1 when N_t + N_(t+1) <= R + 1.
    Y[t][i] are window counts (one species), ticks[t] = N_t. Returns (violations, chances)."""
    bad = chances = 0
    for t, (row, N) in enumerate(zip(Y, ticks)):
        cap = -(-N // (R + 1))
        for i, y in enumerate(row):
            chances += 1
            bad += y > cap
            if t + 1 < len(Y) and y and N + ticks[t + 1] <= R + 1:
                chances += 1
                bad += Y[t + 1][i] > 0
    return bad, chances


def window_synergy(I, q):
    """A6: the two-neighbour contrast read from windows in which each neighbour is lit once and they coincide with
    probability q, given the moment-level contrast I = log(1-p11) - log(1-p10) - log(1-p01) + log(1-p00) (I < 0 for
    the law, 0 for independent causes): log(1 - q (1 - e^I)), between I and 0 and at least log(1 - q)."""
    return math.log(1 - q * (1 - math.exp(I)))

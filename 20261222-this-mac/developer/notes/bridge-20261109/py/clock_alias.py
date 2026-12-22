"""Part 1: a moment-space wave seen through calendar buckets, and what reading the clock gives back.
Agent-written 2026-11-09 for CLOCK-ALIASING.md. Standard library only (Python 3.9).

The law is the theory track's own code, imported read-only (run with -B so nothing is written beside it):
IntegratedField (LAW-AS-NETWORK.md section 2) under GatedClock (section 3). Nothing here fits anything; no real record is
read. Every record is simulated.

Contents
  BranchingRing     the chain-reaction comparator (noisy-OR causes, self-excitation, no refractoriness), same clock
  run_record        one simulated record: moment history, ticks per window, calendar buckets
  arc_clock         the cone clock: longest contiguous arc lit in a window (a lower bound on the moments ticked)
  renewal_*         the refractory cell in closed form (for the covariance theorem A4)
  synergy_*         the interaction contrast on the noisy-OR scale (theorem A6)
  signatures        the three wave signatures, read three ways: by calendar window, by true moment, by inferred clock
"""
import math
import os
import random
import sys

THEORY = "/Users/wrm/Developer/billy/notes/model-update-20261109/py"
if THEORY not in sys.path:
    sys.path.insert(0, THEORY)

from clock_gate import GatedClock            # noqa: E402
from integrated_law import IntegratedField   # noqa: E402

N_CELLS = 24
R_DECL = 3                                    # the law's declared refractoriness


# ------------------------------------------------------------------------------------------ the two processes
def make_wave(beta, seed, chi=0.5, load=0.0, pi_law=None):
    """The law as declared (field_law.ThresholdField defaults), no built-in trigger. pi_law=None is persuadability 1
    everywhere (the law as it stood when part 1 was first run); pi_law=canon.PI_LAWS[...] is the theory track's
    endogenous persuadability (LAW-AS-NETWORK section 8.6)."""
    if pi_law is None:
        return IntegratedField(n=N_CELLS, chi=chi, load=load, trigger=None, beta=beta, seed=seed, symmetric_poles=False)
    return IntegratedField(n=N_CELLS, chi=chi, load=load, trigger=None, beta=beta, seed=seed, pi_law=dict(pi_law),
                           symmetric_poles=False)   # pinned 2026-11-09 ~19:13 CST: the law before Billy's rulings of 18:08 (RECONCILIATION.md §7)


class BranchingRing:
    """Chain reaction on the same ring, in moments: every lit cell is an independent cause. A lit cell lights its
    downstream neighbour (i - 1) with probability b_f, its upstream neighbour with b_b, itself again with b_s, and any
    cell with eps / n; each cell also lights by itself with mu. A cell is lit at s + 1 if any cause succeeds (noisy-OR).
    No refractoriness and no fatigue. It exposes what GatedClock needs."""

    def __init__(self, n=N_CELLS, b_f=0.85, b_b=0.03, b_s=0.08, eps=0.02, mu=0.0, seed=0):
        self.n, self.b_f, self.b_b, self.b_s, self.eps, self.mu = n, b_f, b_b, b_s, eps, mu
        self.rng = random.Random(seed)
        self.a = [0] * n
        self.s = 0
        self.extra = {}
        self.history = {"M": [list(self.a)], "K": [[0] * n]}

    def conductances(self, s):
        return [1.0] * self.n, [1.0] * self.n

    def persuasive_uptake(self):
        return 2.0 * sum(self.a)              # the law's uptake for one lit cell is wf + wb = 2

    def step(self):
        n, a = self.n, self.a
        k = sum(a)
        flat = (1 - self.eps / n) ** k
        na = [0] * n
        for i in range(n):
            q = (1 - self.mu) * flat
            if a[(i + 1) % n]:
                q *= 1 - self.b_f
            if a[(i - 1) % n]:
                q *= 1 - self.b_b
            if a[i]:
                q *= 1 - self.b_s
            if self.extra.get((self.s, i), 0.0) > 0:
                q = 0.0
            na[i] = 1 if self.rng.random() >= q else 0
        self.a = na
        self.history["M"].append(list(na))
        self.history["K"].append([0] * n)
        self.s += 1


def draw_events(T, p_event, amp, seed, n=N_CELLS):
    rng = random.Random(seed)
    ev = {}
    for t in range(T):
        if rng.random() < p_event:
            ev[t] = [(rng.randrange(n), amp)]
    return ev


def run_record(field, T, events, kappa, S_max, seed, mode="poisson"):
    """Run T calendar windows. Returns the moment history of species M, the ticks per window, and the calendar
    buckets Y[t][i] = number of firings of cell i in the moments ticked in window t."""
    clock = GatedClock(field, kappa=kappa, S_max=S_max, mode=mode, seed=seed, events=events,
                       calendar_relax=False)   # pinned 2026-11-09 ~19:13 CST: the law before Billy's rulings of 18:08 (RECONCILIATION.md §7)
    for t in range(T):
        clock.window(t)
    hist, histK = field.history["M"], field.history["K"]
    n = len(hist[0])
    Y, YK, s = [], [], 0
    for N in clock.ticks:
        row, rowK = [0] * n, [0] * n
        for _ in range(N):
            s += 1
            h, hk = hist[s], histK[s]
            for i in range(n):
                row[i] += h[i]
                rowK[i] += hk[i]
        Y.append(row)
        YK.append(rowK)
    return {"hist": hist, "ticks": list(clock.ticks), "Y": Y, "YK": YK, "events": events, "n": n}


# ------------------------------------------------------------------------------------------ the cone clock
def arc_clock(row):
    """Longest contiguous arc of cells lit in one window. Influence moves one cell per moment, so at zero noise a front
    lights exactly one new cell per moment: the arc is at most the moments ticked, and equal to it if a front lives
    through the window (theorem A3)."""
    n = len(row)
    lit = [1 if v > 0 else 0 for v in row]
    if not any(lit):
        return 0
    if all(lit):
        return n
    start = next(i for i in range(n) if not lit[i])
    best = cur = 0
    for k in range(1, n + 1):
        if lit[(start + k) % n]:
            cur += 1
            best = max(best, cur)
        else:
            cur = 0
    return best


def infer_clock(Y, YK=None):
    """The cone clock per window: the longest arc lit in either species' record."""
    if YK is None:
        return [arc_clock(row) for row in Y]
    return [max(arc_clock(a), arc_clock(b)) for a, b in zip(Y, YK)]


# ------------------------------------------------------------------------------------------ A4: the refractory cell
def renewal_u(p, R, K):
    """u[k] = P(fires at moment k | fired at moment 0) for a cell that cannot fire for R moments after firing and
    otherwise fires with probability p each moment (a renewal process). u[0] = 1."""
    u = [1.0] + [0.0] * K
    for k in range(1, K + 1):
        tot = 0.0
        for j in range(R + 1, k + 1):          # first return at gap j
            tot += p * (1 - p) ** (j - R - 1) * u[k - j]
        u[k] = tot
    return u


def renewal_rate(p, R):
    return p / (1 + R * p)


def boundary_cov(p, R, n, m):
    """C(n, m) = Cov(Y_t, Y_t+1 | N_t = n, N_t+1 = m) for the stationary refractory cell: the sum of the moment
    autocovariances c(k) = r (u[k] - r) over every pair of moments on the two sides of the window boundary."""
    r = renewal_rate(p, R)
    u = renewal_u(p, R, n + m)
    return sum(r * (u[(n - a) + b] - r) for a in range(1, n + 1) for b in range(1, m + 1))


def simulate_refractory_cell(p, R, clock_states, clock_P, clock_N, T, seed, burn=200):
    """A refractory cell on an exogenous Markov clock: clock state z_t in clock_states with transition matrix clock_P,
    window t ticks clock_N[z_t] moments. Returns the list of (N_t, Y_t)."""
    rng = random.Random(seed)
    z, ref, out = 0, 0, []
    for t in range(T + burn):
        x, acc = rng.random(), 0.0
        for j, pr in enumerate(clock_P[z]):
            acc += pr
            if x < acc:
                z = j
                break
        N = clock_N[z]
        y = 0
        for _ in range(N):
            if ref > 0:
                ref -= 1
            elif rng.random() < p:
                y += 1
                ref = R
        if t >= burn:
            out.append((N, y))
    return out


# ------------------------------------------------------------------------------------------ A6: synergy
def softplus(z):
    return z + math.log1p(math.exp(-z)) if z > 0 else math.log1p(math.exp(z))


def sigma(z):
    return 1 / (1 + math.exp(-z)) if z >= 0 else math.exp(z) / (1 + math.exp(z))


def synergy_moment(x, a, b):
    """I = log(1-p11) - log(1-p10) - log(1-p01) + log(1-p00) for a logistic cell with base x and inputs a, b.
    Zero for independent causes (noisy-OR); strictly negative here whenever a, b > 0 (softplus is strictly convex)."""
    return -(softplus(x + a + b) - softplus(x + a) - softplus(x + b) + softplus(x))


def synergy_bucket(I, q):
    """The same contrast read on windows where the two inputs coincide in a moment with probability q (theorem A6)."""
    return math.log(1 - q * (1 - math.exp(I)))


def simulate_bucket_synergy(x, a, b, n, trials, seed):
    """Monte Carlo of theorem A6's setting: an eligible logistic cell watched for n moments. In each of the four
    exposure classes (none, up only, down only, both) each present input arrives once, at a uniformly random moment.
    Response: the cell fires at least once in the n moments. Returns the contrast on the noisy-OR scale."""
    rng = random.Random(seed)
    L = {}
    for cls in ("00", "10", "01", "11"):
        silent = 0
        for _ in range(trials):
            su = rng.randrange(n) if cls[0] == "1" else -1
            sd = rng.randrange(n) if cls[1] == "1" else -1
            fired = False
            for s in range(n):
                z = x + (a if s == su else 0.0) + (b if s == sd else 0.0)
                if rng.random() < sigma(z):
                    fired = True
                    break
            silent += 0 if fired else 1
        L[cls] = math.log((silent + 0.5) / (trials + 1.0))
    return L["11"] - L["10"] - L["01"] + L["00"]


# ------------------------------------------------------------------------------------------ signatures
def _ceil_div(a, b):
    return -(-a // b)


def contrast(c):
    """Noisy-OR contrast from counts c[(up, dn)] = [decisions, firings], with a 1/2 continuity correction.
    Returns (I, smallest class size)."""
    L = {}
    for k in ((0, 0), (1, 0), (0, 1), (1, 1)):
        d, f = c.get(k, [0, 0])
        L[k] = math.log((d - f + 0.5) / (d + 1.0))
    return L[(1, 1)] - L[(1, 0)] - L[(0, 1)] + L[(0, 0)], min(c.get(k, [0, 0])[0] for k in L)


def signatures(rec, R=R_DECL, horizon=40, dmax=8, clock="arc"):
    """Pooled counts for the three signatures, each read by calendar window, by true moment and through the inferred
    clock. Returns a dict of raw counts so that seeds can be pooled before any ratio is taken."""
    hist, ticks, Y, n = rec["hist"], rec["ticks"], rec["Y"], rec["n"]
    T, S = len(Y), len(hist) - 1
    Nh = infer_clock(Y, rec.get("YK")) if clock == "arc" else list(ticks)
    out = {}
    # ---- sparsity and clock recovery
    out["cal_cells"] = T * n
    out["cal_zero"] = sum(1 for row in Y for v in row if v == 0)
    out["mom_cells"] = S * n
    out["mom_zero"] = sum(1 for s in range(1, S + 1) for v in hist[s] if v == 0)
    out["win"] = T
    out["win_ticked"] = sum(1 for N in ticks if N > 0)
    out["win_exact"] = sum(1 for N, e in zip(ticks, Nh) if N > 0 and N == e)
    out["win_over"] = sum(1 for N, e in zip(ticks, Nh) if e > N)
    out["win_under"] = sum(1 for N, e in zip(ticks, Nh) if N > 0 and e < N)
    out["moments"] = S
    out["moments_in_single"] = sum(1 for N in ticks if N == 1)
    out["multi_windows"] = sum(1 for N in ticks if N >= 2)
    # ---- (a) lull.  moments: refire within R moments; calendar: refire in the next window
    fires = sum(hist[s][i] for s in range(1, S + 1) for i in range(n))
    out["mom_fires"] = fires
    out["mom_refire_R"] = sum(1 for s in range(1, S + 1) for i in range(n) if hist[s][i]
                              and any(hist[s + g][i] for g in range(1, R + 1) if s + g <= S))
    out["mom_fire_slots"] = S * n
    act = [[1 if v > 0 else 0 for v in row] for row in Y]
    out["cal_active"] = sum(sum(r) for r in act[:-1])
    out["cal_refire_next"] = sum(1 for t in range(T - 1) for i in range(n) if act[t][i] and act[t + 1][i])
    out["cal_slots"] = (T - 1) * n
    #      clock-aware: firings the law forbids given the moments read off the record
    viol = opp = pair_viol = pair_opp = 0
    for t in range(T):
        if Nh[t] == 0:
            continue
        cap = _ceil_div(Nh[t], R + 1)
        for i in range(n):
            if Y[t][i] > 0:
                opp += 1
                viol += 1 if Y[t][i] > cap else 0
        if t + 1 < T and Nh[t + 1] > 0 and Nh[t] + Nh[t + 1] <= R + 1:
            for i in range(n):
                if act[t][i]:
                    pair_opp += 1
                    pair_viol += 1 if act[t + 1][i] else 0
    out["clk_count_opp"], out["clk_count_viol"] = opp, viol
    out["clk_pair_opp"], out["clk_pair_viol"] = pair_opp, pair_viol
    # ---- (b) synergy on the noisy-OR scale.  moments: eligible decisions; calendar: lagged windows;
    #      clock: consecutive ticked windows both read as one moment
    def add(c, up, dn, y):
        e = c.setdefault((up, dn), [0, 0])
        e[0] += 1
        e[1] += y
    cm, cc, ck = {}, {}, {}
    trig_moments = set()
    for s in range(S):
        for i in range(n):
            if any(hist[u][i] for u in range(max(0, s - R + 1), s + 1)):
                continue
            add(cm, hist[s][(i + 1) % n], hist[s][(i - 1) % n], hist[s + 1][i])
    for t in range(T - 1):
        for i in range(n):
            if act[t][i]:
                continue
            add(cc, act[t][(i + 1) % n], act[t][(i - 1) % n], act[t + 1][i])
    ticked = [t for t in range(T) if Nh[t] > 0]
    for a_, b_ in zip(ticked, ticked[1:]):
        if Nh[a_] == 1 and Nh[b_] == 1:
            for i in range(n):
                if act[a_][i]:
                    continue
                add(ck, act[a_][(i + 1) % n], act[a_][(i - 1) % n], act[b_][i])
    out["syn_mom"], out["syn_cal"], out["syn_clk"] = cm, cc, ck
    # ---- (c) fronts after each outside event: onset of the cell d steps downstream (loop order is decreasing j)
    Sh = [0]
    for e in Nh:
        Sh.append(Sh[-1] + e)                       # Sh[t + 1] = inferred moments through window t
    St = [0]
    for N in ticks:
        St.append(St[-1] + N)
    first = {}                                       # window -> index of its first moment
    acc = 0
    for t, N in enumerate(ticks):
        first[t] = acc + 1
        acc += N
    fr = []       # (d, calendar lag, clock lag through onset window, true onset moment lag, N of window, clock lag before it)
    jumps = {}
    for t_ev in sorted(rec["events"]):
        c = rec["events"][t_ev][0][0]
        t0 = next((t for t in range(t_ev, min(T, t_ev + horizon)) if act[t][c]), None)
        if t0 is None or any(act[t][c] for t in range(max(0, t0 - 3), t0)):
            continue
        new_in = {}
        s0 = next(s for s in range(first[t0], first[t0] + ticks[t0]) if hist[s][c])
        for d in range(1, dmax + 1):
            j = (c - d) % n
            td = next((t for t in range(t0, min(T, t0 + horizon)) if act[t][j]), None)
            if td is None:
                break
            sd = next((s for s in range(s0, min(S, s0 + 6 * horizon) + 1) if hist[s][j]), None)
            fr.append((d, td - t0, Sh[td + 1] - Sh[t0], -1 if sd is None else sd - s0, Nh[td], Sh[td] - Sh[t0]))
            new_in[td] = new_in.get(td, 0) + 1
        for td, k in new_in.items():
            jumps[k] = jumps.get(k, 0) + 1
    out["fronts"], out["jumps"] = fr, jumps
    return out


def pool(parts):
    tot = {}
    for p in parts:
        for k, v in p.items():
            if isinstance(v, int):
                tot[k] = tot.get(k, 0) + v
            elif isinstance(v, list):
                tot.setdefault(k, []).extend(v)
            elif k == "jumps":
                d = tot.setdefault(k, {})
                for a, b in v.items():
                    d[a] = d.get(a, 0) + b
            else:
                d = tot.setdefault(k, {})
                for a, b in v.items():
                    e = d.setdefault(a, [0, 0])
                    e[0] += b[0]
                    e[1] += b[1]
    return tot


def corr(xs, ys):
    m = len(xs)
    if m < 3:
        return float("nan")
    mx, my = sum(xs) / m, sum(ys) / m
    sxx = sum((x - mx) ** 2 for x in xs)
    syy = sum((y - my) ** 2 for y in ys)
    if sxx == 0 or syy == 0:
        return float("nan")
    return sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / math.sqrt(sxx * syy)


def summarise(tot):
    """Ratios from pooled counts."""
    r = {}
    r["calendar_empty_share"] = tot["cal_zero"] / tot["cal_cells"]
    r["moment_empty_share"] = tot["mom_zero"] / max(1, tot["mom_cells"])
    r["windows_with_moments_share"] = tot["win_ticked"] / tot["win"]
    r["clock_exact_share"] = tot["win_exact"] / max(1, tot["win_ticked"])
    r["clock_over_share"] = tot["win_over"] / max(1, tot["win"])
    r["clock_under_share"] = tot["win_under"] / max(1, tot["win_ticked"])
    r["moments_in_single_windows_share"] = tot["moments_in_single"] / max(1, tot["moments"])
    rate_m = tot["mom_fires"] / max(1, tot["mom_fire_slots"])
    rate_c = tot["cal_active"] / max(1, tot["cal_slots"])
    r["lull_moment_refire_within_R"] = tot["mom_refire_R"] / max(1, tot["mom_fires"])
    r["lull_moment_refire_expected_if_independent"] = 1 - (1 - rate_m) ** R_DECL
    r["lull_calendar_refire_next"] = tot["cal_refire_next"] / max(1, tot["cal_active"])
    r["lull_calendar_base_rate"] = rate_c
    r["lull_calendar_lift"] = r["lull_calendar_refire_next"] / rate_c if rate_c else float("nan")
    r["lull_clock_count_violations"] = (tot["clk_count_viol"], tot["clk_count_opp"])
    r["lull_clock_pair_violations"] = (tot["clk_pair_viol"], tot["clk_pair_opp"])
    for key in ("syn_mom", "syn_cal", "syn_clk"):
        I, m = contrast(tot[key])
        r[key + "_I"], r[key + "_min_class"] = I, m
        r[key + "_p"] = {"%d%d" % k: (v[1] / v[0] if v[0] else float("nan")) for k, v in sorted(tot[key].items())}
    fr = tot["fronts"]
    r["front_onsets"] = len(fr)
    if fr:
        d = [f[0] for f in fr]
        r["front_corr_calendar"] = corr(d, [f[1] for f in fr])
        r["front_corr_clock"] = corr(d, [f[2] for f in fr])
        r["front_corr_true_onset_moment"] = corr(d, [f[3] for f in fr])
        r["front_true_onset_equals_distance_share"] = sum(1 for f in fr if f[3] == f[0]) / len(fr)
        # theorem A2: d + 1 lies in (S before the onset window, S through it]
        r["front_bracket_holds_share"] = sum(1 for f in fr if f[5] < f[0] + 1 <= f[2]) / len(fr)
        r["front_same_window_as_trigger_share"] = sum(1 for f in fr if f[1] == 0) / len(fr)
    jm = tot["jumps"]
    tj = sum(jm.values())
    r["front_cells_newly_lit_per_window"] = {k: jm[k] / tj for k in sorted(jm)} if tj else {}
    return r

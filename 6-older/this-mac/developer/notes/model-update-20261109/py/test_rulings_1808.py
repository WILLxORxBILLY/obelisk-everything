"""Billy's rulings of 2026-11-09 18:08 CST (notes/reconciliation-20261107/DECISIONS.md), checked in the law's code.
Agent-written 2026-11-09. Standard library only. Run: python3 -B -m unittest test_rulings_1808 -v

TT: Ruling 1, two timescales. Wave state, refractory counts and the order step only on moments; fatigue and resting
    gates also relax per calendar window (clock_gate.GatedClock, calendar_relax=True, the default).
SP: Ruling 2, two symmetric poles. Either species can be triggered; each answers the other's newly read content.
HC: Ruling 3, theta, load and pi0 per quadrant or per cell.
CP: Ruling 4, links of longer range ("couplings").
"""
import math
import random
import unittest

from clock_gate import LAM_CAL, TAU_F_CAL, GatedClock
from field_law import ThresholdField, quadrant_cells, per_cell, QUADRANTS
from field_law_stochastic import StochasticThresholdField
from integrated_law import IntegratedField

N = 24
LAW = dict(pi0=0.3, alpha=3.0, gamma=0.2, lam=0.2, kappa_pi=0.1)       # the declared fast setting (UNIFIED §5.9)


def wave_state(f):
    return (f.s, {X: list(f.a[X]) for X in "MK"}, {X: list(f.ref[X]) for X in "MK"},
            {t: [list(r) for r in f.order.cum[t]] for t in f.order.cum},
            {k: list(v) for k, v in f.read_prev.items()}, {X: [list(r) for r in f.history[X]] for X in "MK"})


def run_episode(f, clk, t0, maxw=150):
    """Windows from t0 until the ring is dark with nothing waiting (after at least two windows), or maxw windows.
    Returns (movement firings, windows used, next window)."""
    t, s0 = t0, f.s
    while True:
        clk.window(t)
        t += 1
        if (f.persuasive_uptake() == 0 and not clk.pending and t > t0 + 1) or t - t0 >= maxw:
            break
    return sum(sum(f.history["M"][s]) for s in range(s0 + 1, f.s + 1)), t - t0, t


# Constants of three sweep-1 runs whose first episode ran more than 120 movement firings and ended, and whose repeat
# under the clock of before drew under 10% of it (notes/refutation-20261109/runs/sweep-1.jsonl, idx 1, 154, 1227).
# Simulated constants of the sweep, not data.
SWEEP_RUNS = {
    1: dict(seed=1000001), 154: dict(seed=1000154), 1227: dict(seed=1001227),
}


def sweep_const(seed):
    """sweep.sample() for a sweep-1 seed, rebuilt here so this test does not import the refutation folder."""
    rng = random.Random(seed)
    return dict(
        chi=rng.uniform(0.05, 0.95), G=rng.choice([0.0, rng.uniform(0.0, 0.5)]), theta=rng.uniform(0.6, 1.4),
        R=rng.choice([2, 3, 4, 5]), tau_F=math.exp(rng.uniform(math.log(20), math.log(400))),
        phi=rng.uniform(0.02, 0.4), kE=rng.uniform(0.0, 0.3), kK=rng.uniform(0.1, 1.5),
        beta=rng.choice([None, None, rng.choice([6, 10, 20, 40])]),
        pi0=rng.uniform(0.05, 0.9), alpha=rng.uniform(0.5, 6.0), kappa_pi=rng.uniform(0.0, 0.5),
        gamma=rng.uniform(0.01, 0.5), lam=rng.uniform(0.01, 0.5),
        kappa=rng.uniform(0.1, 0.6), S_max=rng.choice([3, 4, 5, 6, 7, 8]), amp=rng.uniform(1.0, 4.0),
        cell=rng.randrange(N))


def sweep_field(c, seed, symmetric_poles=False):
    return IntegratedField(n=N, chi=c["chi"], load=c["G"], theta=c["theta"], refractory=c["R"], tau_F=c["tau_F"],
                           phi=c["phi"], kappa_E=c["kE"], kappa_K=c["kK"], trigger=None, beta=c["beta"], seed=seed,
                           pi_law=dict(pi0=c["pi0"], alpha=c["alpha"], gamma=c["gamma"], lam=c["lam"],
                                       kappa_pi=c["kappa_pi"]), symmetric_poles=symmetric_poles)


def sweep_clock(f, c, seed, calendar_relax):
    return GatedClock(f, kappa=c["kappa"], S_max=c["S_max"], seed=seed + 7, events={0: [(c["cell"], c["amp"])]},
                      calendar_relax=calendar_relax)


class TwoTimescales(unittest.TestCase):
    """Ruling 1."""

    def tired_dark_ring(self):
        """Sweep-1 run 1227 (seed 1001227), first episode under the clock of before: the ring goes dark tired."""
        c = sweep_const(1001227)
        f = sweep_field(c, 1001227)
        clk = sweep_clock(f, c, 1001227, calendar_relax=False)
        _, _, t = run_episode(f, clk, 0)
        self.assertEqual(f.persuasive_uptake(), 0)
        self.assertFalse(clk.pending)
        self.assertGreater(max(f.F["M"]), 0.5)           # the ring went dark tired
        self.assertLess(min(f.pi), c["pi0"] - 0.05)      # and with some gates closed below their baseline
        self.c = c
        return f, clk, t

    def test_TT1_a_quiet_gap_ticks_no_moment_freezes_the_wave_and_relaxes_fatigue_and_gates(self):
        """Across W quiet windows with U = 0: no moment ticks; activity, refractory counts, the order, its reads and
        the history are identical; F_X(i) is multiplied by (1 - 1/tau_F_cal)^W exactly and pi_i moves to
        pi0 + (1 - lam_cal)^W (pi_i - pi0)."""
        f, clk, t = self.tired_dark_ring()
        pi0 = self.c["pi0"]
        clk.calendar_relax = True
        W = 400
        before, F0, pi_0 = wave_state(f), {X: list(f.F[X]) for X in "MK"}, list(f.pi)
        for k in range(W):
            self.assertEqual(clk.window(t + k), 0)
        self.assertEqual(sum(clk.ticks[-W:]), 0)
        self.assertEqual(wave_state(f), before)
        keep, stay = (1 - 1 / TAU_F_CAL) ** W, (1 - LAM_CAL) ** W
        for X in "MK":
            for i in range(N):
                self.assertAlmostEqual(f.F[X][i], F0[X][i] * keep, places=12)
        for i in range(N):
            self.assertAlmostEqual(f.pi[i], pi0 + stay * (pi_0[i] - pi0), places=12)
        self.assertLess(max(f.F["M"]), 0.02 * max(F0["M"]))
        self.assertEqual(len(f.calendar_log), W)

    def test_TT2_with_calendar_relax_off_the_whole_state_freezes_as_before(self):
        """calendar_relax=False is the clock of before: E1 of notes/refutation-20261109, fatigue and gates included."""
        f, clk, t = self.tired_dark_ring()
        before, F0, pi_0 = wave_state(f), {X: list(f.F[X]) for X in "MK"}, list(f.pi)
        for k in range(200):
            clk.window(t + k)
        self.assertEqual(wave_state(f), before)
        self.assertEqual({X: list(f.F[X]) for X in "MK"}, F0)
        self.assertEqual(list(f.pi), pi_0)
        self.assertEqual(f.calendar_log, [])

    def test_TT3_relaxing_dt_windows_at_once_is_dt_single_windows(self):
        f, _, _ = self.tired_dark_ring()
        g, _, _ = self.tired_dark_ring()
        f.calendar_relax(dt=37)
        for _ in range(37):
            g.calendar_relax()
        for X in "MK":
            for a, b in zip(f.F[X], g.F[X]):
                self.assertAlmostEqual(a, b, places=12)
        for a, b in zip(f.pi, g.pi):
            self.assertAlmostEqual(a, b, places=12)
        f.calendar_relax(dt=0)                           # no calendar time, no change

    def test_TT4_the_moment_law_is_unchanged(self):
        """Stepped moment by moment, without the clock, the field never calls calendar_relax: the moment-space law
        and every moment-space theorem stand."""
        f = IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=4, pi_law=dict(LAW))
        for _ in range(200):
            f.step()
        self.assertEqual(f.calendar_log, [])

    def test_TT5_after_a_quiet_gap_a_repeat_trigger_gets_a_full_second_episode_at_k0_zero(self):
        """Three sweep-1 runs whose ring the clock of before left closed (repeat under 10% of the first episode).
        Same first episode (the law of before, replayed exactly), then 400 quiet windows at k0 = 0 and the same
        trigger again. With calendar relaxation: no moment ticks in the gap, the wave state is frozen, and the repeat
        draws at least 70% of the first episode. Without it: under 10%, as recorded."""
        for idx, d in SWEEP_RUNS.items():
            c = sweep_const(d["seed"])
            out = {}
            for relax in (False, True):
                f = sweep_field(c, d["seed"])
                clk = sweep_clock(f, c, d["seed"], calendar_relax=False)
                e1, _, t = run_episode(f, clk, 0)
                self.assertEqual(f.persuasive_uptake(), 0, idx)
                clk.calendar_relax = relax
                before, s0 = wave_state(f), f.s
                for k in range(400):
                    clk.window(t + k)
                self.assertEqual(f.s, s0, idx)
                self.assertEqual(wave_state(f), before, idx)
                t += 400
                clk.events[t] = [(c["cell"], c["amp"])]
                e2, _, _ = run_episode(f, clk, t)
                out[relax] = (e1, e2)
            self.assertGreater(out[False][0], 120, idx)
            self.assertLess(out[False][1], 0.1 * out[False][0], idx)
            self.assertGreaterEqual(out[True][1], 0.7 * out[True][0], (idx, out))


class SymmetricPoles(unittest.TestCase):
    """Ruling 2."""

    def test_SP1_a_counter_triggered_episode_drives_the_movement_and_the_reverse(self):
        """Zero noise, no load, full gates. A trigger into K lights M only with the poles symmetric; a trigger into M
        lights K either way (the counter's reaction was always there)."""
        for sym in (True, False):
            k = IntegratedField(chi=0.5, load=0.0, trigger=(10, 0, 2.0, "K"), beta=None, symmetric_poles=sym)
            m = IntegratedField(chi=0.5, load=0.0, trigger=(10, 0, 2.0, "M"), beta=None, symmetric_poles=sym)
            for _ in range(150):
                k.step()
                m.step()
            totK = lambda f, X: sum(map(sum, f.history[X]))
            self.assertGreater(totK(k, "K"), 20)
            self.assertGreater(totK(m, "M"), 20)
            self.assertGreater(totK(m, "K"), 0)
            if sym:
                self.assertGreater(totK(k, "M"), 0)
            else:
                self.assertEqual(totK(k, "M"), 0)

    def test_SP2_the_untriggered_pole_never_fires_first(self):
        """E4 made symmetric [M]: at beta = inf and G < theta, with the trigger into one pole only, the other pole
        fires nowhere before the moment after the first firing of the triggered pole that it can read."""
        for X, Y in (("M", "K"), ("K", "M")):
            for load in (0.0, 0.3, 0.6):
                for cell in (0, 7, 13):
                    f = IntegratedField(chi=0.5, load=load, trigger=(10, cell, 2.0, X), beta=None, pi_law=dict(LAW))
                    for _ in range(200):
                        f.step()
                    first = lambda Z: next((s for s, row in enumerate(f.history[Z]) if any(row)), None)
                    fx, fy = first(X), first(Y)
                    self.assertIsNotNone(fx)
                    if fy is not None:
                        self.assertGreater(fy, fx, (X, load, cell))

    def test_SP3_with_no_order_drive_the_two_poles_are_exchangeable(self):
        """kappa_E = 0 and kappa_MK = kappa_K (the default): the margins of M and K have the same form, so a run
        triggered into K is the run triggered into M with the species exchanged, firing for firing (zero noise, both
        with gates open and with the persuadability law)."""
        for law in (None, dict(LAW)):
            for load in (0.0, 0.3):
                a = IntegratedField(chi=0.5, load=load, kappa_E=0.0, trigger=(10, 3, 2.0, "M"), beta=None, pi_law=law)
                b = IntegratedField(chi=0.5, load=load, kappa_E=0.0, trigger=(10, 3, 2.0, "K"), beta=None, pi_law=law)
                for _ in range(200):
                    a.step()
                    b.step()
                self.assertEqual(a.history["M"], b.history["K"])
                self.assertEqual(a.history["K"], b.history["M"])
                self.assertGreater(sum(map(sum, a.history["M"])), 20)

    def test_SP4_defaults_and_the_law_of_before(self):
        """kappa_MK is kappa_K with symmetric poles and 0 without, unless given; with symmetric_poles=False and full
        gates the law is StochasticThresholdField firing for firing, under noise (PU1 of before)."""
        self.assertEqual(IntegratedField(kappa_K=0.7).kMK, 0.7)
        self.assertEqual(IntegratedField(kappa_K=0.7, symmetric_poles=False).kMK, 0.0)
        self.assertEqual(IntegratedField(kappa_K=0.7, kappa_MK=0.2).kMK, 0.2)
        for beta in (None, 6.0):
            a = StochasticThresholdField(chi=0.5, load=0.3, trigger=(4, 7, 2.0), beta=beta, seed=11)
            b = IntegratedField(chi=0.5, load=0.3, trigger=(4, 7, 2.0), beta=beta, seed=11, symmetric_poles=False)
            c = IntegratedField(chi=0.5, load=0.3, trigger=(4, 7, 2.0), beta=beta, seed=11)
            for _ in range(200):
                a.step()
                b.step()
                c.step()
            self.assertEqual(a.history, b.history)
            self.assertNotEqual(a.history, c.history)       # the symmetric law is a different law

    def test_SP5_the_margin_carries_the_cross_reaction_exactly(self):
        """At every M decision of a noisy run with endogenous gates, the margin is the margin without the cross term
        plus pi_i kappa_MK n_K(i, s), and the term is not always zero."""
        class Rec(IntegratedField):
            def margin(self, X, i, a, new_all, new_M, s, p, g):
                m = super().margin(X, i, a, new_all, new_M, s, p, g)
                if X == "M":
                    k, self.kMK = self.kMK, 0.0
                    m0 = super().margin(X, i, a, new_all, new_M, s, p, g)
                    self.kMK = k
                    x = p[i] * k * self.new_K[i]
                    self.err = max(self.err, abs(m - (m0 + x)))
                    self.hit += x > 0
                return m
        f = Rec(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=2, pi_law=dict(LAW))
        f.err, f.hit = 0.0, 0
        for _ in range(120):
            f.step()
        self.assertLess(f.err, 1e-12)
        self.assertGreater(f.hit, 0)

    def test_SP6_outside_events_name_their_species_through_the_clock(self):
        """An event (cell, amplitude, "K") waits for the next tick, enters K's margin (scaled by pi), not M's, and
        excites the cell's gate; (cell, amplitude) still enters M."""
        for X in ("M", "K"):
            f = IntegratedField(chi=0.5, load=0.0, trigger=None, beta=None, pi_law=dict(LAW))
            ev = (5, 2.0, X) if X == "K" else (5, 2.0)
            clk = GatedClock(f, kappa=1.0, S_max=6, mode="deterministic", events={3: [ev]})
            for t in range(30):
                clk.window(t)
            s_first = next(s for s, row in enumerate(f.history[X]) if any(row))
            self.assertEqual([j for j in range(N) if f.history[X][s_first][j]], [5])
            other = "M" if X == "K" else "K"
            self.assertTrue(not any(f.history[other][s_first]))
            self.assertGreater(f.pi_hist[s_first - 1][5], 0.9)
        with self.assertRaises(ValueError):
            IntegratedField(trigger=(1, 2, 3.0, "Q"))

    def test_SP7_the_cone_is_kept_with_symmetric_poles(self):
        """An extra event at cell 12, moment 40, changes activity, fatigue and gates no faster than one cell per
        moment, with the counter answering movement and the movement answering the counter."""
        def run(extra):
            f = IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=None, pi_law=dict(LAW))
            if extra:
                f.extra[(40, 12, "K")] = 2.0
            for _ in range(80):
                f.step()
            return f
        a, b = run(False), run(True)
        changed_any = False
        for s in range(41, 81):
            for i in range(N):
                d = min(abs(i - 12), N - abs(i - 12))
                diff = (a.history["M"][s][i] != b.history["M"][s][i] or a.history["K"][s][i] != b.history["K"][s][i]
                        or abs(a.pi_hist[s - 1][i] - b.pi_hist[s - 1][i]) > 1e-15)
                changed_any |= diff
                if diff:
                    self.assertLessEqual(d, s - 40, (s, i))
        self.assertTrue(changed_any)


class HeterogeneousCells(unittest.TestCase):
    """Ruling 3."""

    def test_HC1_a_scalar_four_equal_values_and_n_equal_values_are_one_law(self):
        for beta in (None, 6.0):
            runs = []
            for v in (0.9, [0.9] * 4, [0.9] * N):
                f = IntegratedField(chi=0.5, load=0.3, theta=v, trigger=(10, 0, 2.0), beta=beta, seed=5,
                                    pi_law=dict(LAW, pi0=0.3 if isinstance(v, float) else [0.3] * len(v)))
                for _ in range(150):
                    f.step()
                runs.append((f.history, f.pi_hist))
            self.assertEqual(runs[0], runs[1])
            self.assertEqual(runs[0], runs[2])

    def test_HC2_quadrant_values_spread_over_the_declared_quadrants(self):
        v = per_cell([1.0, 2.0, 3.0, 4.0], N)
        names = {"E": "outer", "S": "input", "I": "inner", "O": "output"}
        for k, nm in enumerate("ESIO"):
            self.assertEqual(sorted(quadrant_cells(N)[nm]), sorted(QUADRANTS[names[nm]]))
            for c in QUADRANTS[names[nm]]:
                self.assertEqual(v[c], k + 1.0)
        self.assertEqual(per_cell(list(range(N)), N), [float(i) for i in range(N)])
        self.assertEqual(sorted(sum(quadrant_cells(12).values(), [])), list(range(12)))
        with self.assertRaises(ValueError):
            per_cell([1.0, 2.0, 3.0], N)
        with self.assertRaises(ValueError):
            IntegratedField(theta=[0.9] * 5)

    def test_HC3_a_high_threshold_quadrant_stops_the_wave_and_margins_use_each_cells_constants(self):
        """theta_O = 3 and the rest 0.9, with no order drive (kappa_E = kappa_K = 0), so that at zero noise no cell
        receives more than w_f + w_b = 2 < 3 apart from the trigger: no unit in output ever fires, and the front,
        which runs E -> S -> I -> O, stops at output's edge. The base classes take the same constants. (With the
        declared order drive the retarded read piles up and can pass any fixed threshold, so the bound needs it off.)"""
        th = [0.9, 0.9, 0.9, 3.0]
        for cls, kw in ((IntegratedField, dict(pi_law=dict(LAW))), (StochasticThresholdField, {}), (ThresholdField, {})):
            f = cls(chi=0.5, load=0.0, theta=th, trigger=(10, 0, 2.0), kappa_E=0.0, kappa_K=0.0, **kw)
            for _ in range(200):
                f.step()
            out = QUADRANTS["output"]
            for X in "MK":
                self.assertEqual(sum(f.history[X][s][c] for s in range(201) for c in out), 0, cls.__name__)
            self.assertGreater(sum(f.history["M"][s][c] for s in range(201) for c in QUADRANTS["inner"]), 0)

        class Rec(IntegratedField):
            def margin(self, X, i, a, new_all, new_M, s, p, g):
                m = super().margin(X, i, a, new_all, new_M, s, p, g)
                ex = self.exchange(i, a, p, g) + self.G_c[i] + p[i] * self.drive(X, i, new_all, new_M, s)
                self.err = max(self.err, abs(m - (ex - self.theta_c[i] - self.F[X][i])))
                self.th_seen.add(self.theta_c[i])
                return m
        f = Rec(chi=0.5, load=[0.0, 0.1, 0.2, 0.3], theta=th, trigger=(10, 0, 2.0), beta=6.0, seed=1, pi_law=dict(LAW))
        f.err, f.th_seen = 0.0, set()
        for _ in range(100):
            f.step()
        self.assertLess(f.err, 1e-12)
        self.assertEqual(f.th_seen, {0.9, 3.0})

    def test_HC4_each_cell_rests_at_its_own_baseline(self):
        """pi0 per quadrant: a quiet ring's gates go to their own pi0_i, moment by moment and by calendar windows."""
        pi0 = [0.1, 0.3, 0.5, 0.8]
        want = per_cell(pi0, N)
        f = IntegratedField(chi=0.5, load=0.0, trigger=None, beta=None, pi_law=dict(LAW, pi0=pi0))
        self.assertEqual(f.pi, want)
        f.pi = [1.0] * N
        for _ in range(200):
            f.step()
        for a, b in zip(f.pi, want):
            self.assertAlmostEqual(a, b, places=9)
        f.pi = [1.0] * N
        f.calendar_relax(dt=1000)
        for a, b in zip(f.pi, want):
            self.assertAlmostEqual(a, b, places=9)

    def test_HC5_load_in_one_quadrant_fires_only_there_first(self):
        """G_E = 1.0 above theta = 0.9 and no load elsewhere: at zero noise the first firings are the outer cells
        and only those."""
        f = IntegratedField(chi=0.5, load=[1.0, 0.0, 0.0, 0.0], trigger=None, beta=None)
        f.step()
        self.assertEqual(sorted(j for j in range(N) if f.history["M"][1][j]), sorted(QUADRANTS["outer"]))


class Couplings(unittest.TestCase):
    """Ruling 4."""

    def test_CP1_the_default_is_the_nearest_neighbour_ring(self):
        for beta in (None, 6.0):
            a = IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=beta, seed=3, pi_law=dict(LAW))
            b = IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=beta, seed=3, pi_law=dict(LAW),
                                couplings=[(1, 1.5, 0.5)])
            c = IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=beta, seed=3, pi_law=dict(LAW),
                                couplings=[(1, 1.5, 0.5), (5, 0.0, 0.0)])
            for _ in range(150):
                for f in (a, b, c):
                    f.step()
            self.assertEqual(a.history, b.history)
            self.assertEqual(a.history, c.history)
            self.assertEqual(a.uptake_log, b.uptake_log)
            self.assertEqual(a.pi_hist, c.pi_hist)

    def test_CP2_a_long_link_carries_activation_d_cells_in_one_moment(self):
        """With a link (6, 1.5, 0), cell 18 takes w_f from cell 0: the trigger at cell 0 lights cells 23 and 18 at
        the next moment, which the nearest-neighbour ring forbids."""
        f = IntegratedField(chi=0.5, load=0.0, trigger=(10, 0, 2.0), beta=None, couplings=[(1, 1.5, 0.5), (6, 1.5, 0.0)])
        g = IntegratedField(chi=0.5, load=0.0, trigger=(10, 0, 2.0), beta=None)
        for _ in range(12):
            f.step()
            g.step()
        self.assertEqual(f.history["M"][11][0], 1)
        self.assertEqual(sorted(j for j in range(N) if f.history["M"][12][j]), [18, 23])
        self.assertEqual(sorted(j for j in range(N) if g.history["M"][12][j]), [23])

    def test_CP3_the_cone_of_exchange_is_the_longest_link(self):
        """With links up to d = 3, an event at cell 12, moment 40, on a dark ring, changes activity at most 3 cells
        further per moment (the order is still read at one cell per moment), and it does outrun one cell per moment."""
        cp = [(1, 1.5, 0.5), (3, 1.5, 0.0)]

        def run(extra):
            f = IntegratedField(chi=0.5, load=0.3, trigger=None, beta=None, pi_law=dict(LAW), couplings=cp)
            if extra:
                f.extra[(40, 12)] = 2.0
            for _ in range(70):
                f.step()
            return f
        a, b = run(False), run(True)
        far = 0
        for s in range(41, 71):
            for i in range(N):
                d = min(abs(i - 12), N - abs(i - 12))
                if a.history["M"][s][i] != b.history["M"][s][i] or a.history["K"][s][i] != b.history["K"][s][i]:
                    self.assertLessEqual(d, 3 * (s - 40), (s, i))
                    far = max(far, d - (s - 40))
        self.assertGreater(far, 0)                       # it does outrun one cell per moment

    def test_CP4_a_long_link_is_gated_by_both_ends(self):
        """Fixed gates: with pi = 0 at cell 18 the long link from 0 to 18 carries nothing; uptake counts long links."""
        pis = [1.0] * N
        pis[18] = 0.0
        f = IntegratedField(chi=0.5, load=0.0, trigger=(10, 0, 2.0), beta=None, pi=pis,
                            couplings=[(1, 1.5, 0.5), (6, 1.5, 0.0)])
        for _ in range(12):
            f.step()
        self.assertEqual(f.history["M"][12][18], 0)
        h = IntegratedField(chi=0.5, load=0.0, trigger=None, beta=None, couplings=[(1, 1.5, 0.5), (6, 1.5, 0.0)])
        h.a["M"][0] = 1
        self.assertAlmostEqual(h.persuasive_uptake(), 1.5 + 0.5 + 1.5, places=12)
        with self.assertRaises(ValueError):
            IntegratedField(couplings=[(13, 1.0, 1.0)])
        with self.assertRaises(ValueError):
            IntegratedField(couplings=[(0, 1.0, 1.0)])


if __name__ == "__main__":
    unittest.main(verbosity=2)

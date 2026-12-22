"""Checks for LAW-AS-NETWORK.md §3: moments of persuasive uptake. Agent-written 2026-11-09. Standard library only.
No data; nothing fitted. CG6 to CG9 (added about 17:20) check the bridge session's T9 and CLOCK-ALIASING A1, A3, A5
and A6 on this folder's law (the law: close-then-open, multiplicative excitation, the default).
Pinned 2026-11-09 about 19:00 CST (agent-written), after Billy's rulings of 18:08 CST: CG1 checks the clock of before,
under which fatigue does not decay across quiet calendar time, so its clock passes calendar_relax=False (Ruling 1 is
checked in test_rulings_1808.py, TT1 to TT5); CG3 and CG8 follow one lone front, which the law with symmetric poles
does not keep at the declared constants (UNIFIED-MODEL-20261109.md §6.8), so they pass RECORD (symmetric_poles=False)."""
import cmath
import math
import random
import unittest

from clock_gate import GatedClock, arc_clock, forbidden_firings, poisson_mixture_of_powers, window_synergy
from integrated_law import IntegratedField
from motion import coherence_bound

RECORD = dict(symmetric_poles=False)        # the law as it stood before Billy's rulings of 2026-11-09 18:08 CST


def snapshot(f):
    return (f.s, {X: list(f.a[X]) for X in "MK"}, {X: list(f.ref[X]) for X in "MK"}, {X: list(f.F[X]) for X in "MK"},
            f.order.total())


class MomentsOfUptake(unittest.TestCase):

    def test_CG1_with_only_unpersuadable_activity_no_moment_ticks_and_nothing_decays(self):
        pis = [0.0] * 24
        f = IntegratedField(chi=0.5, load=0.6, trigger=None, beta=4.0, seed=2, pi=pis)
        f.a["M"][5] = f.a["M"][6] = 1                  # lit, but unpersuadable
        f.F["M"][7] = 0.4                              # tired
        before = snapshot(f)
        clock = GatedClock(f, kappa=5.0, mode="poisson", seed=9, calendar_relax=False,   # the clock of before
                           events={3: [(5, 2.0)], 10: [(17, 2.0)]})       # outside events at unpersuadable cells
        for t in range(100):
            self.assertEqual(clock.window(t), 0)
        self.assertEqual(snapshot(f), before)          # frozen: no moments, no decay of fatigue, no noise
        p5 = GatedClock(f, kappa=5.0, mode="poisson", seed=9, k0=0.5)     # version 8's P5 clock, for contrast
        for t in range(100):
            p5.window(t)
        self.assertGreater(sum(p5.ticks), 0)
        self.assertLess(f.F["M"][7], 0.4)              # P5 ages the state in quiet calendar time

    def test_CG2_a_persuasive_event_starts_the_clock_and_the_clock_stops_when_persuasion_stops(self):
        f = IntegratedField(chi=0.5, load=0.0, trigger=None, beta=None)
        clock = GatedClock(f, kappa=0.8, S_max=4, mode="deterministic", events={5: [(0, 2.0)]})
        for t in range(400):
            clock.window(t)
        self.assertEqual(clock.ticks[:5], [0] * 5)     # nothing before the event
        self.assertGreater(clock.ticks[5], 0)          # the event's uptake ticks the clock
        self.assertTrue(all(n <= 4 for n in clock.ticks))
        busy = [t for t, n in enumerate(clock.ticks) if n > 0]
        self.assertGreater(len(busy), 20)              # the wave's own exchange keeps it ticking
        self.assertTrue(all(n == 0 for n in clock.ticks[busy[-1] + 1:]))  # and once persuasion stops, it stops

    def test_CG3_the_calendar_cone_is_S_max_cells_per_window(self):
        f = IntegratedField(chi=0.5, load=0.0, trigger=None, beta=None, **RECORD)
        clock = GatedClock(f, kappa=50.0, S_max=3, mode="deterministic", events={0: [(0, 2.0)]})
        fronts = []
        for t in range(30):
            clock.window(t)
            lit = [j for j in range(24) if f.a["M"][j]]
            fronts.append(lit[0] if len(lit) == 1 else None)
        steps = [((fronts[t] - fronts[t + 1]) % 24) for t in range(29) if fronts[t] is not None and fronts[t + 1] is not None]
        self.assertTrue(steps)
        self.assertTrue(all(s <= 3 for s in steps))


class CalendarCoherence(unittest.TestCase):
    """If moments tick as a Poisson process of rate r, the calendar-time law of a moment chain P is exp(r t (P - I)):
    a continuous-time chain, so the Barato-Seifert bound applies in calendar time. A deterministic wave of one cell
    per moment on N cells then has calendar coherence exactly cot(pi/N), the uniform ring's bound at unbounded
    driving. A deterministic clock leaves the wave undamped."""

    def test_CG4_a_poisson_clock_makes_the_calendar_law_continuous_and_the_bound_returns(self):
        N = 24
        lam1 = cmath.exp(-2j * math.pi / N)            # one cell per moment, loop order
        for rt in (0.5, 3.0, 12.0):
            series = poisson_mixture_of_powers(lam1, rt)
            self.assertAlmostEqual(series, cmath.exp(rt * (lam1 - 1)), places=12)
        z = lam1 - 1
        ratio = abs(z.imag) / abs(z.real)
        self.assertAlmostEqual(ratio, 1 / math.tan(math.pi / N), places=12)
        self.assertAlmostEqual(ratio, coherence_bound(N, 1e9), places=9)
        self.assertAlmostEqual(abs(lam1 ** 12), 1.0, places=12)          # deterministic clock: no decay at all
        rng = random.Random(4)                         # Monte Carlo of the clock itself
        clock = GatedClock(IntegratedField(trigger=None), mode="poisson", seed=5)
        acc, n = 0j, 4000
        for _ in range(n):
            clock.rng = random.Random(rng.random())
            acc += lam1 ** clock.poisson(3.0)
        self.assertLess(abs(acc / n - cmath.exp(3.0 * (lam1 - 1))), 0.04)

    def test_CG5_the_gate_is_a_selective_state_space_step(self):
        """exp(Delta (P - I)): identity at Delta = 0, differentiable in Delta, derivative (P - I) exp(Delta (P - I)).
        With Delta set by the input (uptake), this is the selective discretization of a state-space model whose
        state matrix is the moment chain's generator P - I."""
        N, pl, pb = 24, 0.7, 0.1
        for k in (1, 2, 5):
            lam = (1 - pl - pb) + pl * cmath.exp(-2j * math.pi * k / N) + pb * cmath.exp(2j * math.pi * k / N)
            E = lambda D: poisson_mixture_of_powers(lam, D)
            self.assertAlmostEqual(E(0.0), 1.0, places=14)
            for D in (0.3, 2.0, 7.0):
                h = 1e-6
                fd = (E(D + h) - E(D - h)) / (2 * h)
                self.assertAlmostEqual(fd, (lam - 1) * E(D), places=6)


LAW = dict(pi0=0.3, alpha=3.0, gamma=0.2, lam=0.2, kappa_pi=0.1, order="close_then_open", excitation="multiplicative")


def clocked(beta, seed, windows, load=0.3, chi=0.5, refractory=3, kappa=0.25, events=None, trigger=(10, 0, 2.0), **kw):
    """The law under the declared Poisson clock. Returns (field, per-window movement counts, ticks)."""
    f = IntegratedField(chi=chi, load=load, trigger=None, beta=beta, seed=seed, pi_law=dict(LAW), refractory=refractory,
                        **kw)
    ev = dict(events or {})
    if trigger:
        ev.setdefault(trigger[0], []).append((trigger[1], trigger[2]))
    clock = GatedClock(f, kappa=kappa, mode="poisson", seed=seed + 500, events=ev)
    Y, ticks = [], []
    for t in range(windows):
        s0 = f.s
        N = clock.window(t)
        Y.append([sum(f.history["M"][u][j] for u in range(s0 + 1, f.s + 1)) for j in range(24)])
        ticks.append(N)
    return f, Y, ticks


class ReadingWindows(unittest.TestCase):

    def test_CG6_a_dark_ring_ticks_no_moment_and_fires_nothing_while_stepping_it_does(self):
        """T9 and A1: with every gate above zero, uptake is zero exactly when no cell is lit and no event is waiting;
        then no moment ticks and nothing fires, at any noise and load. The same rings stepped without the clock fire."""
        for beta, load in ((20.0, 0.6), (10.0, 0.3), (4.0, 0.3)):
            f = IntegratedField(chi=0.5, load=load, trigger=None, beta=beta, seed=3, pi_law=dict(LAW))
            clock = GatedClock(f, mode="poisson", seed=4)
            before = snapshot(f)
            self.assertEqual(sum(clock.window(t) for t in range(500)), 0)
            self.assertEqual(snapshot(f), before)
            g = IntegratedField(chi=0.5, load=load, trigger=None, beta=beta, seed=3, pi_law=dict(LAW))
            for _ in range(300):
                g.step()
            self.assertGreater(sum(map(sum, g.history["M"])) + sum(map(sum, g.history["K"])), 0, (beta, load))
        f = IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=5, pi_law=dict(LAW))
        for _ in range(200):
            lit = any(f.a["M"]) or any(f.a["K"])
            self.assertEqual(f.persuasive_uptake() > 0, lit)
            f.step()

    def test_CG7_given_the_clock_the_law_never_fires_a_forbidden_firing_and_a_refractory_free_ring_does(self):
        """A5, a yes-or-no test with no parameter: zero violations for the law under the declared clock at beta 20, 10
        and 4 (events at random cells in 3% of windows); the same ring with no refractoriness violates it."""
        rng = random.Random(1)
        events = {t: [(rng.randrange(24), 2.0)] for t in range(400) if rng.random() < 0.03}
        for beta in (20.0, 10.0, 4.0):
            for seed in (0, 1):
                f, Y, ticks = clocked(beta, seed, 400, events=events)
                bad, chances = forbidden_firings(Y, ticks)
                self.assertEqual(bad, 0, (beta, seed))
                self.assertGreater(chances, 1000)
        f, Y, ticks = clocked(10.0, 0, 400, events=events, refractory=0)
        self.assertGreater(forbidden_firings(Y, ticks)[0], 20)

    def test_CG8_the_longest_lit_arc_reads_the_moments_of_a_window_at_zero_noise(self):
        """A3: zero noise, one triggered front under the declared clock. Whenever the movement species is lit in a
        window, the longest lit arc is at most the window's moments; when the trigger's front lives through the window,
        it equals them."""
        from check_pi_persistence import lineage
        for seed in range(6):
            f, Y, ticks = clocked(None, seed, 200, trigger=(0, 0, 2.0), **RECORD)
            cells, D = lineage(f.history["M"], first=1)
            alive = {s for (s, j) in cells}
            s0 = 0
            for row, N in zip(Y, ticks):
                if any(row):
                    self.assertLessEqual(arc_clock(row), N, seed)
                if N and all(u in alive for u in range(s0 + 1, s0 + N + 1)) and (s0 in alive or s0 == 0):
                    self.assertEqual(arc_clock(row), N, seed)
                s0 += N

    def test_CG9_window_synergy_is_capped_by_how_often_the_two_inputs_coincide(self):
        """A6, exact: enumerate every timing of the two neighbours' single firings in a window of n moments and compute
        the window-level probabilities of no firing; the contrast is log(1 - q (1 - e^I)) with q = 1/n, between I and 0."""
        sp = lambda z: math.log1p(math.exp(z))
        for x, a, b in ((-2.0, 2.0, 2.0), (-4.0, 3.0, 2.5), (-1.0, 1.0, 4.0)):
            q0 = lambda u, d: 1 - 1 / (1 + math.exp(-(x + a * u + b * d)))       # P(no firing in one moment)
            I = -(sp(x + a + b) - sp(x + a) - sp(x + b) + sp(x))
            self.assertAlmostEqual(I, math.log(q0(1, 1)) - math.log(q0(1, 0)) - math.log(q0(0, 1)) + math.log(q0(0, 0)),
                                   places=12)
            self.assertLess(I, 0)
            for n in (1, 2, 3, 6):
                both = sum(math.prod(q0(int(m == tu), int(m == td)) for m in range(n))
                           for tu in range(n) for td in range(n)) / n ** 2
                up = q0(1, 0) * q0(0, 0) ** (n - 1)
                dn = q0(0, 1) * q0(0, 0) ** (n - 1)
                none = q0(0, 0) ** n
                Iw = math.log(both) - math.log(up) - math.log(dn) + math.log(none)
                self.assertAlmostEqual(Iw, window_synergy(I, 1 / n), places=12)
                self.assertLessEqual(I - 1e-12, Iw)
                self.assertGreaterEqual(Iw, math.log(1 - 1 / n) - 1e-12 if n > 1 else -math.inf)
                self.assertLessEqual(Iw, 0.0)


if __name__ == "__main__":
    unittest.main()

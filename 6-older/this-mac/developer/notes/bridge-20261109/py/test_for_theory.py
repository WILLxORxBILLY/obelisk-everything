"""Checks for PROOFS-FOR-THEORY.md. Agent-written 2026-11-09. Standard library only.
Run: cd notes/bridge-20261109/py && python3 -E -s -B -m unittest test_for_theory -v
Every check runs on the theory track's own law (imported read-only). No data; nothing fitted."""
import cmath
import math
import sys
import unittest

import canon
import clock_alias as ca
import for_theory as ft

sys.path.insert(0, canon.THEORY)
import kinetic_ising as ki                                   # noqa: E402
from clock_gate import GatedClock                            # noqa: E402
from integrated_law import IntegratedField                   # noqa: E402

N = 24

# Every test in this file was written and first run on the persuadability law as it stood before 15:56 (additive
# excitation; perceived gate "receiver_only"). The theory track's defaults have since changed, so that record law is
# named here explicitly. ft.make names each arm's own form; the perceiving classes name their own link.
RECORD = {name: ft.record_law(law) for name, law in canon.PI_LAWS.items()}
# Pinned 2026-11-09 about 19:13 CST (agent-written): Billy's rulings of 18:08 CST made the theory law's poles symmetric
# and its clock relax fatigue and gates per calendar window. Every proof checked here is of the law before 18:08, so
# every field here is built with RECORD_LAW and every clock with calendar_relax=False (RECONCILIATION.md §7). Since
# Billy's order of 19:27 the likelihood's poles are symmetric by default too, so T6's decisions_pi takes RECORD_LAW.
RECORD_LAW = dict(symmetric_poles=False)


def run(f, moments):
    for _ in range(moments):
        f.step()
    return f


class T1OrderIsABroadcast(unittest.TestCase):
    def test_T1_every_deposit_is_read_once_by_every_cell_within_12_moments(self):
        f = run(IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=2,
                                pi_law=dict(RECORD["fast"]), **RECORD_LAW), 200)
        M, K = f.history["M"], f.history["K"]
        deposits = sum(sum(M[u]) + sum(K[u]) for u in range(0, 188))       # made by moment 187: all read by 199
        for i in range(N):
            # exactly: by moment 199 cell i has read every deposit of cell j made by moment 199 - d(i, j), and no other
            exact = sum(M[u][j] + K[u][j] for j in range(N) for u in range(0, 200 - min(abs(i - j), N - abs(i - j))))
            self.assertEqual(f.order.read(i, 199, "all", with_imprint=False), exact)
            # what cell i has read by 199 is at least every deposit made by 187, and at most every deposit made by 199
            got = f.order.read(i, 199, "all", with_imprint=False)
            self.assertGreaterEqual(got, deposits)
            self.assertLessEqual(got, sum(sum(M[u]) + sum(K[u]) for u in range(0, 200)))

    def test_T1_a_cells_own_firing_is_newly_read_by_it_at_once_and_opens_its_gate(self):
        for name, law in RECORD.items():
            f = run(ft.make("law", law, load=0.3, forced=[(20, "M", 5)]), 22)
            self.assertEqual(f.history["M"][21][5], 1)
            opened = law["pi0"] + (1 - math.exp(-law["alpha"] * law["kappa_pi"])) * (1 - law["pi0"])
            self.assertAlmostEqual(f.pi_hist[21][5], opened, places=9)     # 0.481, not 0.30
            self.assertAlmostEqual(opened, 0.4814, places=3)


class T2StrayFiring(unittest.TestCase):
    def test_T2_under_the_law_one_stray_firing_on_a_rested_ring_starts_a_wave_under_load(self):
        for name, law in RECORD.items():
            f = run(ft.make("law", law, load=0.3, forced=[(20, "M", 5)]), 60)
            M = f.history["M"]
            self.assertEqual(sum(map(sum, M[:21])), 0)                      # the ring was dark and rested
            for d in range(0, 30):
                self.assertEqual(M[21 + d][(5 - d) % N], 1)                 # the stray firing runs on, one cell a moment
            g = f.pi_hist[21][5] * f.pi_hist[21][4]
            self.assertGreater(g * 1.5 + 0.3 - 0.9, 0.09)                   # margin + 0.097, not - 0.17
            lo, hi = ft.relay_threshold(load=0.3)
            self.assertGreater(f.pi_hist[21][5], hi)

    def test_T2_without_load_it_does_not(self):
        for name, law in RECORD.items():
            f = run(ft.make("law", law, load=0.0, forced=[(20, "M", 5)]), 60)
            self.assertEqual(sum(map(sum, f.history["M"])), 1)
            self.assertLess(f.pi_hist[21][5], ft.relay_threshold(load=0.0)[0])

    def test_T2_the_threshold_is_where_the_formula_puts_it(self):
        """Sweep the baseline pi0 (so the stray cell's gate moves) and compare relay with the closed form."""
        for load in (0.0, 0.3):
            lo, hi = ft.relay_threshold(load=load)
            for pi0 in [k / 50 for k in range(1, 46)]:
                law = dict(RECORD["fast"], pi0=pi0)
                f = run(ft.make("law", law, load=load, forced=[(20, "M", 5)]), 23)
                relayed = f.history["M"][22][4] == 1
                gs, gr = f.pi_hist[21][5], f.pi_hist[21][4]
                # exact condition at this moment (rested receiver; its own read of the stray deposit arrives next moment)
                self.assertEqual(relayed, gs * gr * 1.5 + load - 0.9 >= 0, (load, pi0))
                if gs >= hi:
                    self.assertTrue(relayed)
                if gs < lo:
                    self.assertFalse(relayed)


class T3RestingGate(unittest.TestCase):
    def test_T3_closed_form_of_the_resting_gate_under_steady_reading(self):
        for name, law in RECORD.items():
            for x in (0.0, 0.5, 1.0, 2.0):
                pi = law["pi0"]
                for _ in range(2000):
                    pr = pi + law["lam"] * (law["pi0"] - pi)
                    pi = pr + (1 - math.exp(-law["alpha"] * law["kappa_pi"] * x)) * (1 - pr)
                self.assertAlmostEqual(pi, ft.resting_gate(law["pi0"], law["lam"], law["alpha"], law["kappa_pi"], x), places=9)
        self.assertAlmostEqual(ft.resting_gate(0.3, 0.2, 3, 0.1, 0.0), 0.3)

    def test_T3_while_one_wave_runs_no_cell_rests_below_the_relay_threshold(self):
        """The law, zero noise, load 0.3: at every moment after the first lap, the least open cell on the whole ring
        that is not itself just behind the front is still above the threshold at which a stray firing is passed on."""
        hi = ft.relay_threshold(load=0.3)[1]
        for name, law in RECORD.items():
            f = run(ft.make("law", law, load=0.3, trigger=(10, 0, 2.0)), 200)
            least = min(min(f.pi_hist[s]) for s in range(60, 200))
            self.assertGreater(least, hi, name)


class T4Alternatives(unittest.TestCase):
    def test_T4_both_alternatives_stop_the_stray_firing_and_keep_the_front(self):
        for variant in ("product", "no_self_read"):
            for name, law in RECORD.items():
                for load in (0.0, 0.3):
                    f = run(ft.make(variant, law, load=load, forced=[(20, "M", 5)]), 60)
                    self.assertEqual(sum(map(sum, f.history["M"])), 1)
                    self.assertAlmostEqual(f.pi_hist[21][5], law["pi0"], places=9)
                    g = run(ft.make(variant, law, load=load, trigger=(10, 0, 2.0)), 300)
                    for d in range(0, 290):
                        self.assertEqual(g.history["M"][11 + d][(-d) % N], 1)

    def test_T4_product_form_keeps_the_cone_the_bounds_and_the_reduction(self):
        for name, law in RECORD.items():
            a = run(ft.make("product", law, load=0.3, trigger=(10, 0, 2.0)), 120)
            b = ft.make("product", law, load=0.3, trigger=(10, 0, 2.0))
            b.extra[(40, 12)] = 1.0
            run(b, 120)
            for s in range(40, 120):
                for j in range(N):
                    d = min(abs(j - 12), N - abs(j - 12))
                    if d > s - 40:
                        self.assertEqual(a.pi_hist[s][j], b.pi_hist[s][j])
            noisy = run(ft.make("product", law, load=0.3, beta=4.0, seed=3, trigger=(10, 0, 2.0)), 200)
            self.assertTrue(all(0.0 <= v <= 1.0 for row in noisy.pi_hist for v in row))
            # with kappa_pi = 0 the product form and the law are the same rule
            l0 = dict(law, kappa_pi=0.0)
            p = run(ft.make("product", l0, load=0.3, beta=10.0, seed=5, trigger=(10, 0, 2.0)), 150)
            q = run(ft.make("law", l0, load=0.3, beta=10.0, seed=5, trigger=(10, 0, 2.0)), 150)
            self.assertEqual(p.history, q.history)

    def test_T4_under_the_product_form_a_quiet_cell_goes_back_to_the_baseline_whatever_it_reads(self):
        law = RECORD["fast"]
        f = run(ft.make("product", law, load=0.0, trigger=(10, 0, 2.0)), 200)
        # far from the front (no lit neighbour for at least 8 moments) the gate is at or below the baseline plus what
        # relaxation has not yet removed: bounded by pi0 + (1 - pi0)(1 - lam)^8
        cap = law["pi0"] + (1 - law["pi0"]) * (1 - law["lam"]) ** 8
        for s in range(60, 200):
            lit = {j for X in ("M", "K") for j in range(N) if any(f.history[X][u][j] for u in range(s - 9, s + 1))}
            near = {(j + d) % N for j in lit for d in (-1, 0, 1)}
            for j in range(N):
                if j not in near:
                    self.assertLessEqual(f.pi_hist[s][j], cap + 1e-12)


class T7PerceivedGate(unittest.TestCase):
    def test_T7_under_the_perceived_gate_a_stray_firing_starts_a_wave_even_with_no_load(self):
        Perceived, _, _ = ft.perceiving_classes()
        for name, law in RECORD.items():
            for load in (0.0, 0.3):
                f = Perceived(chi=0.5, load=load, trigger=None, beta=None, seed=1, pi_law=dict(law), **RECORD_LAW)
                f.forced = frozenset([(20, "M", 5)])
                run(f, 60)
                for d in range(0, 30):
                    self.assertEqual(f.history["M"][21 + d][(5 - d) % N], 1)
                self.assertAlmostEqual(f.pi_hist[21][5], 0.4814, places=3)   # the sender's own gate is low, and unused
                trust = f.pihat_hist[21][(4, 5)]
                self.assertAlmostEqual(trust, f.pihat0, places=12)            # the receiver's starting trust
                # the statement's condition, with the code's own starting trust (1.0 at 14:28, 0.9 since 15:10)
                self.assertGreater(f.pi_hist[21][4] * trust * 1.5 + load - 0.9, 0.3)

    def test_T7_keeping_the_senders_channel_stops_it_and_is_the_product_gate_while_trust_is_whole(self):
        _, SenderKept, _ = ft.perceiving_classes()
        for name, law in RECORD.items():
            f = SenderKept(chi=0.5, load=0.0, trigger=None, beta=None, seed=1, pi_law=dict(law), **RECORD_LAW)
            f.forced = frozenset([(20, "M", 5)])
            run(f, 60)
            self.assertEqual(sum(map(sum, f.history["M"])), 1)
            # with trust held at 1 it is the product gate of section 5.4, firing for firing, under noise
            for beta, seed in ((10.0, 3), (4.0, 4)):
                a = run(SenderKept(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=beta, seed=seed, pi_law=dict(law),
                                   perception={"trust_all": True}, **RECORD_LAW), 150)
                b = run(IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=beta, seed=seed,
                                        pi_law=dict(law), **RECORD_LAW), 150)
                self.assertEqual(a.history, b.history)

    def test_T7_sender_kept_and_product_form_together_stop_it_under_load_too_and_keep_the_front(self):
        _, SenderKept, Both = ft.perceiving_classes()
        for name, law in RECORD.items():
            # the sender's channel alone brings back section 5.4's gate, and with it T2: under load 0.3 it passes
            f = SenderKept(chi=0.5, load=0.3, trigger=None, beta=None, seed=1, pi_law=dict(law), **RECORD_LAW)
            f.forced = frozenset([(20, "M", 5)])
            run(f, 60)
            self.assertGreater(sum(map(sum, f.history["M"])), 20)
            for load in (0.0, 0.3):
                g = Both(chi=0.5, load=load, trigger=None, beta=None, seed=1, pi_law=dict(law), **RECORD_LAW)
                g.forced = frozenset([(20, "M", 5)])
                run(g, 60)
                self.assertEqual(sum(map(sum, g.history["M"])), 1)
                h = run(Both(chi=0.5, load=load, trigger=(10, 0, 2.0), beta=None, seed=1, pi_law=dict(law), **RECORD_LAW), 300)
                for d in range(290):
                    self.assertEqual(h.history["M"][11 + d][(-d) % N], 1)

    def test_T7_with_the_senders_channel_kept_a_receiver_that_distrusts_still_takes_nothing(self):
        _, SenderKept, _ = ft.perceiving_classes()
        law = RECORD["fast"]
        f = SenderKept(chi=0.5, load=0.0, trigger=(10, 0, 2.0), beta=None, seed=1, pi_law=dict(law),
                       pihat_override={(23, 0): 0.0})                         # cell 23 distrusts cell 0
        run(f, 40)
        self.assertEqual(f.history["M"][11][0], 1)
        self.assertEqual(sum(f.history["M"][s][23] for s in range(41)), 0)   # the front does not pass


class T9MomentsTickOnlyOnUptake(unittest.TestCase):
    def test_T9_a_dark_ring_has_no_moments_so_nothing_can_fire_on_it(self):
        """The theory track's clock with k0 = 0 (P-Mom): no lit cell and no outside event waiting means no uptake, no
        tick, no firing, at any noise and load. Stepping the same ring without the clock does fire."""
        law = RECORD["fast"]
        for beta, load in ((20.0, 0.6), (10.0, 0.3), (4.0, 0.3)):
            f = IntegratedField(chi=0.5, load=load, trigger=None, beta=beta, seed=1, pi_law=dict(law), **RECORD_LAW)
            c = GatedClock(f, kappa=1.0, S_max=6, mode="poisson", seed=2, calendar_relax=False)
            for t in range(500):
                c.window(t)
            self.assertEqual(sum(c.ticks), 0)
            self.assertEqual(sum(map(sum, f.history["M"])) + sum(map(sum, f.history["K"])), 0)
            g = run(IntegratedField(chi=0.5, load=load, trigger=None, beta=beta, seed=1, pi_law=dict(law), **RECORD_LAW), 300)
            self.assertGreater(sum(map(sum, g.history["M"])) + sum(map(sum, g.history["K"])), 300)

    def test_T9_uptake_is_zero_exactly_when_the_ring_is_dark(self):
        law = RECORD["fast"]
        f = IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=10.0, seed=4, pi_law=dict(law), **RECORD_LAW)
        for _ in range(200):
            f.step()
            lit = sum(f.a["M"]) + sum(f.a["K"])
            self.assertEqual(f.persuasive_uptake() > 0, lit > 0)

    def test_T9_at_the_persistence_checks_own_settings_nothing_fires_after_the_ring_first_goes_dark(self):
        """So ending each run at its first dark moment, as moments of uptake require, changes neither the stray-firing
        count nor the front's survival in that check, for the law or for the product form."""
        for variant, r in (("law", "fast"), ("law", "slow"), ("product", "fast"), ("product", "slow")):
            after = went = dark = 0
            for k in range(3000, 3030):
                f = run(ft.make(variant, RECORD[r], load=0.3, beta=20.0, seed=k, trigger=(10, 0, 2.0)), 300)
                seen = False
                for s in range(11, 301):
                    if sum(f.history["M"][s]) + sum(f.history["K"][s]) == 0:
                        seen = True
                        dark += 1
                    elif seen:
                        after += sum(f.history["M"][s]) + sum(f.history["K"][s])
                went += seen
            self.assertEqual(after, 0, (variant, r))
            type(self).report = getattr(type(self), "report", []) + [(variant, r, went, dark)]
        print("\nT9 runs of 30 that went dark, and dark moments stepped anyway:", type(self).report)


class T5SameAtEveryCellWithNoise(unittest.TestCase):
    def test_T5_turn_the_trigger_and_the_noise_and_the_whole_noisy_history_turns(self):
        for name, law in RECORD.items():
            for beta in (10.0, 4.0):
                base = ft.TableNoiseField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=beta, pi_law=dict(law), **RECORD_LAW)
                base.table_seed = 7
                run(base, 150)
                self.assertGreater(sum(map(sum, base.history["M"])), 20)
                for k in (5, 17):
                    f = ft.TableNoiseField(chi=0.5, load=0.3, trigger=(10, k, 2.0), beta=beta, pi_law=dict(law), **RECORD_LAW)
                    f.table_seed, f.shift = 7, k
                    run(f, 150)
                    for X in ("M", "K"):
                        for s in range(151):
                            self.assertEqual([f.history[X][s][(i + k) % N] for i in range(N)], base.history[X][s])
                    for s in range(150):
                        for i in range(N):
                            self.assertAlmostEqual(f.pi_hist[s][(i + k) % N], base.pi_hist[s][i], places=12)

    def test_T5_the_lean_turns_in_the_lab_and_stands_still_in_the_moving_frame_with_the_same_size(self):
        law = RECORD["fast"]
        f = run(IntegratedField(chi=0.5, load=0.0, trigger=(10, 0, 2.0), beta=20.0, seed=11, pi_law=dict(law), **RECORD_LAW), 400)
        w = cmath.exp(2j * math.pi / N)
        lean = [sum(a * w ** (-j) for j, a in enumerate(row)) for row in f.history["M"]]
        co = [z * w ** (-s) for s, z in enumerate(lean)]                    # the frame that moves one cell a moment
        for tau in (1, 5, 12, 24):
            C = sum(lean[s + tau] * lean[s].conjugate() for s in range(11, 400 - tau))
            Cc = sum(co[s + tau] * co[s].conjugate() for s in range(11, 400 - tau))
            self.assertAlmostEqual(abs(C), abs(Cc), places=9)               # same size in both frames
            self.assertAlmostEqual(abs(cmath.phase(Cc)), 0.0, delta=0.15)   # no turning in the moving frame
            want = (tau * 2 * math.pi / N + math.pi) % (2 * math.pi) - math.pi
            self.assertAlmostEqual(abs(cmath.phase(C * cmath.exp(-1j * want))), 0.0, delta=0.15)


class T6WindowsBackIntoMoments(unittest.TestCase):
    def record(self, beta, seed, law, T=120, kappa=1.0):
        f = IntegratedField(chi=0.5, load=0.0, trigger=None, beta=beta, seed=seed, pi_law=dict(law), **RECORD_LAW)
        clock = GatedClock(f, kappa=kappa, S_max=6, mode="poisson", seed=seed + 50, events={0: [(0, 2.0)]},
                           calendar_relax=False)
        for t in range(T):
            clock.window(t)
        Y, YK, s = [], [], 0
        for Nt in clock.ticks:
            row, rowK = [0] * N, [0] * N
            for _ in range(Nt):
                s += 1
                for i in range(N):
                    row[i] += f.history["M"][s][i]
                    rowK[i] += f.history["K"][s][i]
            Y.append(row)
            YK.append(rowK)
        return f, clock.ticks, Y, YK

    def test_T6_at_zero_noise_the_movement_record_is_rebuilt_exactly(self):
        law = RECORD["fast"]
        for seed in range(10):
            f, ticks, Y, YK = self.record(None, seed, law)
            rebuilt = ft.unbundle(Y, YK)
            self.assertEqual(rebuilt["M"], f.history["M"][:len(rebuilt["M"])])
            self.assertEqual(len(rebuilt["M"]), len(f.history["M"]))

    def test_T6_taking_windows_for_moments_breaks_the_likelihood_and_rebuilding_only_partly_mends_it(self):
        """The theory track's exact likelihood, evaluated at the true parameters: its score should average zero.
        On the true moment record it does. On windows taken for moments it does not. On the rebuilt record, under
        noise, the bias is smaller in most components and is not gone."""
        law = RECORD["fast"]
        beta = 20.0
        th = ki.natural_params(beta, 0.5, 0.0)
        sums = {"true": [], "window": [], "rebuilt": []}
        for seed in range(30):
            f, ticks, Y, YK = self.record(beta, 100 + seed, law, T=80)
            S = sum(ticks)
            recs = {"true": {X: f.history[X][:S + 1] for X in ("M", "K")}, "window": ft.window_as_moment(Y, YK),
                    "rebuilt": ft.unbundle(Y, YK)}
            for key, hist in recs.items():
                D = ki.plain(ki.decisions_pi(hist, law, trigger=(0, 0, 2.0), **RECORD_LAW))
                sums[key].append(ki.grad(th, D))
        z = {}
        for key, rows in sums.items():
            z[key] = []
            for k in range(len(th)):
                v = [r[k] for r in rows]
                m = sum(v) / len(v)
                sd = math.sqrt(sum((x - m) ** 2 for x in v) / (len(v) - 1)) or 1.0
                z[key].append(m / (sd / math.sqrt(len(v))))
        print("\nT6 score z-values at the truth (wS, wK, G-theta, kE, kK, phi, trigger):")
        for key in ("true", "window", "rebuilt"):
            print("   %-8s" % key, " ".join("%7.1f" % v for v in z[key]))
        type(self).z = z
        self.assertTrue(all(abs(v) < 4 for v in z["true"]))
        self.assertGreater(max(abs(v) for v in z["window"]), 20)
        self.assertLess(max(abs(v) for v in z["rebuilt"]), max(abs(v) for v in z["window"]) / 3)
        self.assertGreater(max(abs(v) for v in z["rebuilt"]), 4)           # not mended: stated, not hidden


if __name__ == "__main__":
    unittest.main()
